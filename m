From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] Add formatting guides / coding style
Date: Sun, 03 Aug 2025 13:21:36 +0000
Message-ID: <430636.patch.6cfeaab82e5c@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/6cfeaab82e5c8a7fd2801b63482b9f37b26da2f9
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/.clang-format                         | 35 +++++++++++++++++++
 .../src/.editorconfig                         | 29 +++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/.clang-format
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/.editorconfig

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/.clang-format b/pkgs/by-name/ca/calamares-nixos-extensions/src/.clang-format
new file mode 100644
index 000000000000..aa4aa0e2a395
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/.clang-format
@@ -0,0 +1,35 @@
+#   SPDX-FileCopyrightText: no
+#   SPDX-License-Identifier: CC0-1.0
+---
+BasedOnStyle: WebKit
+
+AlignAfterOpenBracket: Align
+AlignEscapedNewlines: DontAlign
+AllowAllParametersOfDeclarationOnNextLine: "false"
+AllowShortFunctionsOnASingleLine: Inline
+AllowShortIfStatementsOnASingleLine: "false"
+AllowShortLoopsOnASingleLine: "false"
+AlwaysBreakAfterReturnType: TopLevelDefinitions
+AlwaysBreakTemplateDeclarations: Yes
+BinPackArguments: "false"
+BinPackParameters: "false"
+BreakBeforeBraces: Allman
+BreakBeforeTernaryOperators: "true"
+BreakConstructorInitializers: BeforeComma
+ColumnLimit: 120
+Cpp11BracedListStyle: "false"
+FixNamespaceComments: "true"
+IncludeBlocks: Preserve
+IndentWidth: "4"
+MaxEmptyLinesToKeep: "2"
+NamespaceIndentation: None
+PointerAlignment: Left
+ReflowComments: "false"
+SortIncludes: "true"
+SpaceAfterCStyleCast: "false"
+SpacesBeforeTrailingComments: "2"
+# SpaceInEmptyBlock: "true"
+SpacesInAngles: "true"
+SpacesInParentheses: "true"
+SpacesInSquareBrackets: "true"
+Standard: Cpp11
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/.editorconfig b/pkgs/by-name/ca/calamares-nixos-extensions/src/.editorconfig
new file mode 100644
index 000000000000..44e191e5c8a0
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/.editorconfig
@@ -0,0 +1,29 @@
+#   SPDX-FileCopyrightText: no
+#   SPDX-License-Identifier: CC0-1.0
+
+root = true
+
+[*]
+charset = utf-8
+end_of_line = lf
+trim_trailing_whitespace = true
+
+[CMakeLists.txt]
+indent_style = space
+indent_size = 4
+insert_final_newline = true
+
+[*.cmake]
+indent_style = space
+indent_size = 4
+insert_final_newline = true
+
+[*.{py,cpp,h}]
+indent_style = space
+indent_size = 4
+insert_final_newline = true
+
+[*.sh]
+indent_style = tab
+insert_final_newline = true
+
