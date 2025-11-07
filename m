From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.lsp-tree-sitter: 0.0.18 -> 0.1.1
Date: Fri, 07 Nov 2025 02:35:57 +0000
Message-ID: <459340.patch.4f26e36f399d@nixpkgs.nixlore.dev>
In-Reply-To: <459340@nixpkgs.nixlore.dev>
References: <459340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459340/commits/4f26e36f399d62490722f2eaa9c4561c80be5aa0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lsp-tree-sitter/default.nix            | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/lsp-tree-sitter/default.nix b/pkgs/development/python-modules/lsp-tree-sitter/default.nix
index 37395c94091e..262b4155713a 100644
--- a/pkgs/development/python-modules/lsp-tree-sitter/default.nix
+++ b/pkgs/development/python-modules/lsp-tree-sitter/default.nix
@@ -7,21 +7,21 @@
   colorama,
   jinja2,
   jsonschema,
-  pygls,
+  pygls_2,
   tree-sitter,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "lsp-tree-sitter";
-  version = "0.0.18";
+  version = "0.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "neomutt";
     repo = "lsp-tree-sitter";
     tag = version;
-    hash = "sha256-Hjl3EASaOWmLZpBxmyelSUTy7jJEIEo77IIQh5DHIbg=";
+    hash = "sha256-H5yb33ZsqRtqm1zlnOI0WUfcM2VDKn+qyezmFNtdLGA=";
   };
 
   build-system = [
@@ -33,7 +33,7 @@ buildPythonPackage rec {
     colorama
     jinja2
     jsonschema
-    pygls
+    pygls_2
     tree-sitter
   ];
   nativeCheckInputs = [ pytestCheckHook ];
