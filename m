From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.glyphslib: 6.16.1 -> 6.17.2
Date: Sat, 31 Oct 2026 02:07:06 +0000
Message-ID: <581229.patch.10e840afcf83@nixpkgs.nixlore.dev>
In-Reply-To: <581229@nixpkgs.nixlore.dev>
References: <581229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581229/commits/10e840afcf83db0dadbf85d650c090177cb816f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/glyphslib/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/glyphslib/default.nix b/pkgs/development/python-modules/glyphslib/default.nix
index 3175106c63b0..dd90c1bbd47b 100644
--- a/pkgs/development/python-modules/glyphslib/default.nix
+++ b/pkgs/development/python-modules/glyphslib/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "glyphslib";
-  version = "6.16.1";
+  version = "6.17.2";
 
   pyproject = true;
 
@@ -25,7 +25,7 @@ buildPythonPackage (finalAttrs: {
     owner = "googlefonts";
     repo = "glyphsLib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RKIybZCF+Ft6zQ85Gh5L5n1/LtSmiBZAGfN/nDAZKEs=";
+    hash = "sha256-LeGo1IrZRNzsEuIHsFLlK3HpAjeemQl9apwppe2g9Ik=";
   };
 
   build-system = [ setuptools-scm ];
@@ -46,11 +46,6 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "glyphsLib" ];
 
-  disabledTestPaths = [
-    "tests/builder/designspace_gen_test.py" # this test tries to use non-existent font "CoolFoundry Examplary Serif"
-    "tests/builder/interpolation_test.py" # this test tries to use a font that previous test should made
-  ];
-
   meta = {
     description = "Bridge from Glyphs source files (.glyphs) to UFOs and Designspace files via defcon and designspaceLib";
     homepage = "https://github.com/googlefonts/glyphsLib";
