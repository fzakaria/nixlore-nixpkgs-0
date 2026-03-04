From: "Jhony Elmer Angulo Fabian" <leohjaf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tree-sitter-grammars.tree-sitter-vue: pin to 2026-01-24 commit
Date: Wed, 04 Mar 2026 06:34:14 +0000
Message-ID: <496492.patch.02a1f1c0cf2e@nixpkgs.nixlore.dev>
In-Reply-To: <496492@nixpkgs.nixlore.dev>
References: <496492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496492/commits/02a1f1c0cf2e70c0cadbaaa3f5022d70cb6f0f0c
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch tree-sitter-vue source to tree-sitter-grammars/tree-sitter-vue
and pin it to commit ce8011a414fdf8091f4e4071752efc376f4afb08
(2026-01-24), while keeping version at 0.1.0 because upstream
does not provide a newer tag/release version
---
 .../parsing/tree-sitter/grammars/grammar-sources.nix     | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 87b94bfa0e78..688460ca8199 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -2867,10 +2867,11 @@
   };
 
   vue = {
-    version = "0.2.1-unstable-2021-04-04";
-    url = "github:ikatyang/tree-sitter-vue";
-    rev = "91fe2754796cd8fba5f229505a23fa08f3546c06";
-    hash = "sha256-NeuNpMsKZUP5mrLCjJEOSLD6tlJpNO4Z/rFUqZLHE1A=";
+    version = "0.1.0";
+    url = "github:tree-sitter-grammars/tree-sitter-vue";
+    # NOTE: no upstream tag; using commit from 2026-01-24
+    rev = "ce8011a414fdf8091f4e4071752efc376f4afb08";
+    hash = "sha256-pCoyDRuRCpfpJh7vQIM8yZz5aPcqrdYlTJGM/K5oQFs=";
     meta = {
       license = lib.licenses.mit;
     };
