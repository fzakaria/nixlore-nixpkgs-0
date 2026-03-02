From: "puzzlewolf" <nixos@nora.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] strictdoc: 0.10.1 -> 0.18.1
Date: Mon, 02 Mar 2026 10:33:57 +0000
Message-ID: <495782.patch.feed1c9e586f@nixpkgs.nixlore.dev>
In-Reply-To: <495782@nixpkgs.nixlore.dev>
References: <495782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495782/commits/feed1c9e586f96f308980a8ff93692507f1c8a54
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strictdoc/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/strictdoc/package.nix b/pkgs/by-name/st/strictdoc/package.nix
index 6fdc3c8ad010..fb6036920c6b 100644
--- a/pkgs/by-name/st/strictdoc/package.nix
+++ b/pkgs/by-name/st/strictdoc/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "strictdoc";
-  version = "0.10.1";
+  version = "0.18.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strictdoc-project";
     repo = "strictdoc";
     tag = finalAttrs.version;
-    hash = "sha256-TXrSv6V5fMhcx4YolTfsFwgGL5qxNp67iv62KDC5H00=";
+    hash = "sha256-pfKEPdEYCW8pMOD5DH9oNVK1ypQKfFMUOXryte+JdCs=";
   };
 
   build-system = [
@@ -32,6 +32,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     lark
     lxml
     openpyxl
+    orjson
+    pandas
+    plotly
     pybtex
     pygments
     python-multipart
@@ -46,6 +49,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     tree-sitter
     tree-sitter-grammars.tree-sitter-cpp
     tree-sitter-grammars.tree-sitter-python
+    tree-sitter-grammars.tree-sitter-rust
     uvicorn
     webdriver-manager
     websockets
@@ -76,7 +80,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/strictdoc-project/strictdoc";
     changelog = "https://github.com/strictdoc-project/strictdoc/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.puzzlewolf ];
     mainProgram = "strictdoc";
   };
 })
