From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-*: remove myself from maintainers
Date: Thu, 12 Feb 2026 19:24:36 +0000
Message-ID: <489891.patch.b9bd3c1e9d9f@nixpkgs.nixlore.dev>
In-Reply-To: <489891@nixpkgs.nixlore.dev>
References: <489891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489891/commits/b9bd3c1e9d9ffa6c4c5c3bcd5b41da097cbd21c5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I never used any of these packages, and its just easier for me if I'm no
longer a maintainer. Either someone else can pick them up, or they can
get dropped from the tree.

(cherry picked from commit f35eac813e52669bc412ac3854efe1524fbd949d)
---
 pkgs/by-name/co/coc-clangd/package.nix        | 2 +-
 pkgs/by-name/co/coc-css/package.nix           | 2 +-
 pkgs/by-name/co/coc-diagnostic/package.nix    | 2 +-
 pkgs/by-name/co/coc-docker/package.nix        | 2 +-
 pkgs/by-name/co/coc-emmet/package.nix         | 2 +-
 pkgs/by-name/co/coc-eslint/package.nix        | 2 +-
 pkgs/by-name/co/coc-explorer/package.nix      | 2 +-
 pkgs/by-name/co/coc-flutter/package.nix       | 2 +-
 pkgs/by-name/co/coc-git/package.nix           | 2 +-
 pkgs/by-name/co/coc-haxe/package.nix          | 2 +-
 pkgs/by-name/co/coc-highlight/package.nix     | 2 +-
 pkgs/by-name/co/coc-html/package.nix          | 2 +-
 pkgs/by-name/co/coc-java/package.nix          | 2 +-
 pkgs/by-name/co/coc-jest/package.nix          | 2 +-
 pkgs/by-name/co/coc-json/package.nix          | 2 +-
 pkgs/by-name/co/coc-lists/package.nix         | 2 +-
 pkgs/by-name/co/coc-markdownlint/package.nix  | 2 +-
 pkgs/by-name/co/coc-nginx/package.nix         | 2 +-
 pkgs/by-name/co/coc-pairs/package.nix         | 2 +-
 pkgs/by-name/co/coc-prettier/package.nix      | 2 +-
 pkgs/by-name/co/coc-pyright/package.nix       | 2 +-
 pkgs/by-name/co/coc-r-lsp/package.nix         | 2 +-
 pkgs/by-name/co/coc-rust-analyzer/package.nix | 2 +-
 pkgs/by-name/co/coc-sh/package.nix            | 2 +-
 pkgs/by-name/co/coc-smartf/package.nix        | 2 +-
 pkgs/by-name/co/coc-snippets/package.nix      | 2 +-
 pkgs/by-name/co/coc-solargraph/package.nix    | 2 +-
 pkgs/by-name/co/coc-spell-checker/package.nix | 2 +-
 pkgs/by-name/co/coc-sqlfluff/package.nix      | 2 +-
 pkgs/by-name/co/coc-stylelint/package.nix     | 2 +-
 pkgs/by-name/co/coc-tabnine/package.nix       | 2 +-
 pkgs/by-name/co/coc-texlab/package.nix        | 2 +-
 pkgs/by-name/co/coc-vimlsp/package.nix        | 2 +-
 pkgs/by-name/co/coc-vimtex/package.nix        | 2 +-
 pkgs/by-name/co/coc-wxml/package.nix          | 2 +-
 pkgs/by-name/co/coc-yaml/package.nix          | 2 +-
 pkgs/by-name/co/coc-yank/package.nix          | 2 +-
 37 files changed, 37 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/co/coc-clangd/package.nix b/pkgs/by-name/co/coc-clangd/package.nix
index 032df2f18d7e..836cdc460b52 100644
--- a/pkgs/by-name/co/coc-clangd/package.nix
+++ b/pkgs/by-name/co/coc-clangd/package.nix
@@ -22,6 +22,6 @@ buildNpmPackage {
     description = "clangd extension for coc.nvim";
     homepage = "https://github.com/clangd/coc-clangd";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/co/coc-css/package.nix b/pkgs/by-name/co/coc-css/package.nix
index bf595960b7e8..4170b868db77 100644
--- a/pkgs/by-name/co/coc-css/package.nix
+++ b/pkgs/by-name/co/coc-css/package.nix
@@ -38,6 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Css language server extension for coc.nvim";
     homepage = "https://github.com/neoclide/coc-css";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-diagnostic/package.nix b/pkgs/by-name/co/coc-diagnostic/package.nix
index 8a8c8d1bc30a..c8c7a42d8dc6 100644
--- a/pkgs/by-name/co/coc-diagnostic/package.nix
+++ b/pkgs/by-name/co/coc-diagnostic/package.nix
@@ -41,6 +41,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Diagnostic-languageserver extension for coc.nvim";
     homepage = "https://github.com/iamcco/coc-diagnostic";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-docker/package.nix b/pkgs/by-name/co/coc-docker/package.nix
index 5bc473f46974..b67ce7968301 100644
--- a/pkgs/by-name/co/coc-docker/package.nix
+++ b/pkgs/by-name/co/coc-docker/package.nix
@@ -21,6 +21,6 @@ buildNpmPackage (finalAttrs: {
     description = "Docker language server extension using dockerfile-language-server-nodejs for coc.nvim";
     homepage = "https://github.com/josa42/coc-docker";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-emmet/package.nix b/pkgs/by-name/co/coc-emmet/package.nix
index 78b43c0d3196..7d2bd93c087d 100644
--- a/pkgs/by-name/co/coc-emmet/package.nix
+++ b/pkgs/by-name/co/coc-emmet/package.nix
@@ -40,6 +40,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Emmet extension for coc.nvim";
     homepage = "https://github.com/neoclide/coc-emmet";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-eslint/package.nix b/pkgs/by-name/co/coc-eslint/package.nix
index c6380b7cf82e..f7254641c164 100644
--- a/pkgs/by-name/co/coc-eslint/package.nix
+++ b/pkgs/by-name/co/coc-eslint/package.nix
@@ -24,6 +24,6 @@ buildNpmPackage (finalAttrs: {
     description = "Eslint extension for coc.nvim";
     homepage = "https://github.com/neoclide/coc-eslint";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-explorer/package.nix b/pkgs/by-name/co/coc-explorer/package.nix
index 9eb1ff0a95b3..8b2f685877e2 100644
--- a/pkgs/by-name/co/coc-explorer/package.nix
+++ b/pkgs/by-name/co/coc-explorer/package.nix
@@ -40,6 +40,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Explorer for coc.nvim";
     homepage = "https://github.com/weirongxu/coc-explorer";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-flutter/package.nix b/pkgs/by-name/co/coc-flutter/package.nix
index 1451c935e879..829d05dfb469 100644
--- a/pkgs/by-name/co/coc-flutter/package.nix
+++ b/pkgs/by-name/co/coc-flutter/package.nix
@@ -67,6 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Flutter support for (Neo)vim";
     homepage = "https://github.com/iamcco/coc-flutter";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-git/package.nix b/pkgs/by-name/co/coc-git/package.nix
index bfe5a4445631..6bb092a61862 100644
--- a/pkgs/by-name/co/coc-git/package.nix
+++ b/pkgs/by-name/co/coc-git/package.nix
@@ -27,6 +27,6 @@ buildNpmPackage (finalAttrs: {
     description = "Git integration of coc.nvim";
     homepage = "https://github.com/neoclide/coc-git";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-haxe/package.nix b/pkgs/by-name/co/coc-haxe/package.nix
index ba184cbf75fe..ba30fd86c99f 100644
--- a/pkgs/by-name/co/coc-haxe/package.nix
+++ b/pkgs/by-name/co/coc-haxe/package.nix
@@ -26,6 +26,6 @@ buildNpmPackage (finalAttrs: {
     description = "Haxe language server extension for coc.nvim";
     homepage = "https://github.com/vantreeseba/coc-haxe";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-highlight/package.nix b/pkgs/by-name/co/coc-highlight/package.nix
index 1e013743718e..125da2892575 100644
--- a/pkgs/by-name/co/coc-highlight/package.nix
+++ b/pkgs/by-name/co/coc-highlight/package.nix
@@ -40,6 +40,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Highlight extension for coc.nvim";
     homepage = "https://github.com/neoclide/coc-highlight";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-html/package.nix b/pkgs/by-name/co/coc-html/package.nix
index b1cb3dc0b246..445d47432525 100644
--- a/pkgs/by-name/co/coc-html/package.nix
+++ b/pkgs/by-name/co/coc-html/package.nix
@@ -38,6 +38,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Html language server extension for coc.nvim";
     homepage = "https://github.com/neoclide/coc-html";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-java/package.nix b/pkgs/by-name/co/coc-java/package.nix
index ff4341114e2e..48cc8ca2a813 100644
--- a/pkgs/by-name/co/coc-java/package.nix
+++ b/pkgs/by-name/co/coc-java/package.nix
@@ -24,6 +24,6 @@ buildNpmPackage (finalAttrs: {
     description = "Java extension for coc.nvim";
     homepage = "https://github.com/neoclide/coc-java";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-jest/package.nix b/pkgs/by-name/co/coc-jest/package.nix
index 7880a4a69630..8a1ce29f42e6 100644
--- a/pkgs/by-name/co/coc-jest/package.nix
+++ b/pkgs/by-name/co/coc-jest/package.nix
@@ -29,6 +29,6 @@ buildNpmPackage {
     description = "Jest extension for coc.nvim";
     homepage = "https://github.com/neoclide/coc-jest";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/co/coc-json/package.nix b/pkgs/by-name/co/coc-json/package.nix
index bf70392609dc..30fa16b8dc69 100644
--- a/pkgs/by-name/co/coc-json/package.nix
+++ b/pkgs/by-name/co/coc-json/package.nix
@@ -26,6 +26,6 @@ buildNpmPackage (finalAttrs: {
     description = "JSON language extension for coc.nvim";
     homepage = "https://github.com/neoclide/coc-json";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-lists/package.nix b/pkgs/by-name/co/coc-lists/package.nix
index 18ebcc1978be..b5fa23812c58 100644
--- a/pkgs/by-name/co/coc-lists/package.nix
+++ b/pkgs/by-name/co/coc-lists/package.nix
@@ -26,6 +26,6 @@ buildNpmPackage (finalAttrs: {
     description = "Common lists for coc.nvim";
     homepage = "https://github.com/neoclide/coc-lists";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-markdownlint/package.nix b/pkgs/by-name/co/coc-markdownlint/package.nix
index f68a289a230f..e8777da2a098 100644
--- a/pkgs/by-name/co/coc-markdownlint/package.nix
+++ b/pkgs/by-name/co/coc-markdownlint/package.nix
@@ -24,6 +24,6 @@ buildNpmPackage {
     description = "Markdownlint extension for coc.nvim";
     homepage = "https://github.com/fannheyward/coc-markdownlint";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/co/coc-nginx/package.nix b/pkgs/by-name/co/coc-nginx/package.nix
index 7ffe64dc2314..0e199256f13d 100644
--- a/pkgs/by-name/co/coc-nginx/package.nix
+++ b/pkgs/by-name/co/coc-nginx/package.nix
@@ -66,6 +66,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "nginx-language-server extension for coc.nvim";
     homepage = "https://github.com/yaegassy/coc-nginx";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-pairs/package.nix b/pkgs/by-name/co/coc-pairs/package.nix
index 7cd3e79d9533..b3ea649b751e 100644
--- a/pkgs/by-name/co/coc-pairs/package.nix
+++ b/pkgs/by-name/co/coc-pairs/package.nix
@@ -27,6 +27,6 @@ buildNpmPackage (finalAttrs: {
     description = "Basic auto pairs extension for coc.nvim";
     homepage = "https://github.com/neoclide/coc-pairs";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-prettier/package.nix b/pkgs/by-name/co/coc-prettier/package.nix
index d632e4ec547a..82d92d45cb2d 100644
--- a/pkgs/by-name/co/coc-prettier/package.nix
+++ b/pkgs/by-name/co/coc-prettier/package.nix
@@ -26,6 +26,6 @@ buildNpmPackage (finalAttrs: {
     description = "Prettier extension for coc.nvim";
     homepage = "https://github.com/neoclide/coc-prettier";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-pyright/package.nix b/pkgs/by-name/co/coc-pyright/package.nix
index 34bcf59b756d..c388e0abf705 100644
--- a/pkgs/by-name/co/coc-pyright/package.nix
+++ b/pkgs/by-name/co/coc-pyright/package.nix
@@ -22,6 +22,6 @@ buildNpmPackage {
     description = "Pyright extension for coc.nvim";
     homepage = "https://github.com/fannheyward/coc-pyright";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/co/coc-r-lsp/package.nix b/pkgs/by-name/co/coc-r-lsp/package.nix
index af8c885ff0ac..5041dd5de652 100644
--- a/pkgs/by-name/co/coc-r-lsp/package.nix
+++ b/pkgs/by-name/co/coc-r-lsp/package.nix
@@ -40,6 +40,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "R LSP client for coc.nvim";
     homepage = "https://github.com/neoclide/coc-r-lsp";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-rust-analyzer/package.nix b/pkgs/by-name/co/coc-rust-analyzer/package.nix
index e41f5bcd892d..d447c44f7587 100644
--- a/pkgs/by-name/co/coc-rust-analyzer/package.nix
+++ b/pkgs/by-name/co/coc-rust-analyzer/package.nix
@@ -24,6 +24,6 @@ buildNpmPackage {
     description = "Rust-analyzer extension for coc.nvim";
     homepage = "https://github.com/fannheyward/coc-rust-analyzer";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/co/coc-sh/package.nix b/pkgs/by-name/co/coc-sh/package.nix
index ab800f279348..baa427a1b7d8 100644
--- a/pkgs/by-name/co/coc-sh/package.nix
+++ b/pkgs/by-name/co/coc-sh/package.nix
@@ -26,6 +26,6 @@ buildNpmPackage (finalAttrs: {
     description = "bash-language-server for coc.nvim";
     homepage = "https://github.com/josa42/coc-sh";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-smartf/package.nix b/pkgs/by-name/co/coc-smartf/package.nix
index debc471d419f..a59f0fa0017c 100644
--- a/pkgs/by-name/co/coc-smartf/package.nix
+++ b/pkgs/by-name/co/coc-smartf/package.nix
@@ -66,6 +66,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Make jump to character easier";
     homepage = "https://github.com/neoclide/coc-smartf";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-snippets/package.nix b/pkgs/by-name/co/coc-snippets/package.nix
index 68a13262d155..96e208a1bb7e 100644
--- a/pkgs/by-name/co/coc-snippets/package.nix
+++ b/pkgs/by-name/co/coc-snippets/package.nix
@@ -26,6 +26,6 @@ buildNpmPackage (finalAttrs: {
     description = "Snippets solution for coc.nvim";
     homepage = "https://github.com/neoclide/coc-snippets";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-solargraph/package.nix b/pkgs/by-name/co/coc-solargraph/package.nix
index a21fb429acc1..bd9d99a63a84 100644
--- a/pkgs/by-name/co/coc-solargraph/package.nix
+++ b/pkgs/by-name/co/coc-solargraph/package.nix
@@ -68,6 +68,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Solargraph extension for coc.nvim";
     homepage = "https://github.com/neoclide/coc-solargraph";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-spell-checker/package.nix b/pkgs/by-name/co/coc-spell-checker/package.nix
index afb716ce7d1c..05f9d31bdd66 100644
--- a/pkgs/by-name/co/coc-spell-checker/package.nix
+++ b/pkgs/by-name/co/coc-spell-checker/package.nix
@@ -38,6 +38,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Basic spell checker that works well with camelCase code for (Neo)vim";
     homepage = "https://github.com/iamcco/coc-spell-checker";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-sqlfluff/package.nix b/pkgs/by-name/co/coc-sqlfluff/package.nix
index 278987f8446a..1b608a6765cb 100644
--- a/pkgs/by-name/co/coc-sqlfluff/package.nix
+++ b/pkgs/by-name/co/coc-sqlfluff/package.nix
@@ -66,6 +66,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "SQLFluff extension for coc.nvim";
     homepage = "https://github.com/yaegassy/coc-sqlfluff";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-stylelint/package.nix b/pkgs/by-name/co/coc-stylelint/package.nix
index abd256ec6090..40a12dbd98e4 100644
--- a/pkgs/by-name/co/coc-stylelint/package.nix
+++ b/pkgs/by-name/co/coc-stylelint/package.nix
@@ -46,6 +46,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Stylelint extension for coc.nvim";
     homepage = "https://github.com/neoclide/coc-stylelint";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-tabnine/package.nix b/pkgs/by-name/co/coc-tabnine/package.nix
index ea7d850dd90b..959eeb526aec 100644
--- a/pkgs/by-name/co/coc-tabnine/package.nix
+++ b/pkgs/by-name/co/coc-tabnine/package.nix
@@ -68,6 +68,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Tabnine extension for coc.nvim";
     homepage = "https://github.com/neoclide/coc-tabnine";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-texlab/package.nix b/pkgs/by-name/co/coc-texlab/package.nix
index c260c3059447..4c262994ca5c 100644
--- a/pkgs/by-name/co/coc-texlab/package.nix
+++ b/pkgs/by-name/co/coc-texlab/package.nix
@@ -66,6 +66,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "TexLab extension for coc.nvim";
     homepage = "https://github.com/fannheyward/coc-texlab";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-vimlsp/package.nix b/pkgs/by-name/co/coc-vimlsp/package.nix
index 7090854bc472..395441c17dea 100644
--- a/pkgs/by-name/co/coc-vimlsp/package.nix
+++ b/pkgs/by-name/co/coc-vimlsp/package.nix
@@ -40,6 +40,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "vim-language-server extension for coc.nvim";
     homepage = "https://github.com/iamcco/coc-vimlsp";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-vimtex/package.nix b/pkgs/by-name/co/coc-vimtex/package.nix
index e886d7c86f1d..3707d13b745b 100644
--- a/pkgs/by-name/co/coc-vimtex/package.nix
+++ b/pkgs/by-name/co/coc-vimtex/package.nix
@@ -36,6 +36,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "VimTeX extension for coc.nvim";
     homepage = "https://github.com/neoclide/coc-vimtex";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-wxml/package.nix b/pkgs/by-name/co/coc-wxml/package.nix
index 1bcea339cc24..caf706f21679 100644
--- a/pkgs/by-name/co/coc-wxml/package.nix
+++ b/pkgs/by-name/co/coc-wxml/package.nix
@@ -46,6 +46,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Wxml extension for coc.nvim";
     homepage = "https://github.com/neoclide/coc-wxml";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-yaml/package.nix b/pkgs/by-name/co/coc-yaml/package.nix
index 623fa936ddc8..8d289d16851c 100644
--- a/pkgs/by-name/co/coc-yaml/package.nix
+++ b/pkgs/by-name/co/coc-yaml/package.nix
@@ -29,6 +29,6 @@ buildNpmPackage (finalAttrs: {
     description = "Yaml language server extension for coc.nvim";
     homepage = "https://github.com/neoclide/coc-yaml";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/co/coc-yank/package.nix b/pkgs/by-name/co/coc-yank/package.nix
index e6e433f48e85..ccfcaa68e870 100644
--- a/pkgs/by-name/co/coc-yank/package.nix
+++ b/pkgs/by-name/co/coc-yank/package.nix
@@ -53,6 +53,6 @@ buildNpmPackage (finalAttrs: {
     description = "Yank highlight and persist yank history support for vim";
     homepage = "https://github.com/neoclide/coc-yank";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
