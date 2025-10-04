extends TextForgeMode

var keyword_colors: Dictionary[Color, Array] = {
	U.get_syntax_color(U.SyntaxColors.KEYWORD_1): [ "as", "break", "const", "continue", "crate", "else", "enum", "extern", "false", "fn", "for", "if", "impl", "in", "let", "loop", "match", "mod", "move", "mut", "pub", "ref", "return", "self", "Self", "static", "struct", "super", "trait", "true", "type", "unsafe", "use", "where", "while" ],
	U.get_syntax_color(U.SyntaxColors.KEYWORD_2): [ "cfg", "derive", "test", "macro_rules", "format_args", "include_str", "include_bytes", "async", "await", "dyn", "try", "union" ],
	U.get_syntax_color(U.SyntaxColors.KEYWORD_3): [ "abstract", "become", "box", "do", "final", "macro", "override", "priv", "typeof", "unsized", "virtual", "yield" ],
}
var code_regions: Array[Array] = [
	[U.get_syntax_color(U.SyntaxColors.STRING), '"', '"', false],
	[U.get_syntax_color(U.SyntaxColors.STRING), '#"', '"#', false],
	[U.get_syntax_color(U.SyntaxColors.STRING), '###"', '"###', false],
	[U.get_syntax_color(U.SyntaxColors.COMMENT), "//", "", true],
	[U.get_syntax_color(U.SyntaxColors.COMMENT), "/*", "*/", false],
	[U.get_syntax_color(U.SyntaxColors.DOC_COMMENT), "///", "", true],
	[U.get_syntax_color(U.SyntaxColors.DOC_COMMENT), "//!", "", true],
]

func _initialize_mode() -> Error:
	_initialize_highlighter()
	comment_delimiters.append({
		"start_key": "/*",
		"end_key": "*/",
		"line_only": false,
	})
	comment_delimiters.append({
		"start_key": "//",
		"end_key": "",
		"line_only": true,
	})
	comment_delimiters.append({
		"start_key": "///",
		"end_key": "",
		"line_only": true,
	})
	comment_delimiters.append({
		"start_key": "//!",
		"end_key": "",
		"line_only": true,
	})
	string_delimiters.append({
		"start_key": '"',
		"end_key": '"',
		"line_only": false,
	})
	string_delimiters.append({
		"start_key": '#"',
		"end_key": '"#',
		"line_only": false,
	})
	string_delimiters.append({
		"start_key": '###"',
		"end_key": '"###',
		"line_only": false,
	})
	
	return OK


func _update_code_completion_options(text: String) -> void:
	for color in keyword_colors:
		for keyword in keyword_colors[color]:
			Global.get_editor().add_code_completion_option(CodeEdit.KIND_CLASS, keyword, keyword, color)


func _initialize_highlighter() -> void:
	syntax_highlighter = CodeHighlighter.new()
	syntax_highlighter.number_color = U.get_syntax_color(U.SyntaxColors.NUMBER)
	syntax_highlighter.symbol_color = U.get_syntax_color(U.SyntaxColors.SYMBOL)
	syntax_highlighter.function_color = U.get_syntax_color(U.SyntaxColors.FUNCTION)
	syntax_highlighter.member_variable_color = U.get_syntax_color(U.SyntaxColors.MEMBER)
	for color in keyword_colors:
		for keyword in keyword_colors[color]:
			syntax_highlighter.add_keyword_color(keyword, color)
	for region in code_regions:
		syntax_highlighter.add_color_region(region[1], region[2], region[0], region[3])
