From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.parsnip: 0.6.0 -> 1.0.0
Date: Sun, 12 Jul 2026 09:14:01 +0000
Message-ID: <540990.patch.8a8445ec5e05@nixpkgs.nixlore.dev>
In-Reply-To: <540990@nixpkgs.nixlore.dev>
References: <540990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540990/commits/8a8445ec5e05530d1fa3910c778156297d7196c5
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/glotzerlab/parsnip/compare/v0.6.0...v1.0.0

Changelog: https://github.com/glotzerlab/parsnip/blob/v1.0.0/changelog.rst
---
 pkgs/development/python-modules/parsnip/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/parsnip/default.nix b/pkgs/development/python-modules/parsnip/default.nix
index d71458cca8bf..ecba18084e7b 100644
--- a/pkgs/development/python-modules/parsnip/default.nix
+++ b/pkgs/development/python-modules/parsnip/default.nix
@@ -14,6 +14,7 @@
   # tests
   ase,
   gemmi,
+  gsd,
   pycifrw,
   pytest-doctestplus,
   pytestCheckHook,
@@ -22,7 +23,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "parsnip";
-  version = "0.6.0";
+  version = "1.0.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -31,7 +32,7 @@ buildPythonPackage (finalAttrs: {
     owner = "glotzerlab";
     repo = "parsnip";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A1YoTBRN3ukcueUso5P2zPZ/pxu25k9h6aI7+AQvr1Q=";
+    hash = "sha256-27FEp+Z+Q4a2RR01YVmN7eUClpto8uUysp5mZWeKz7M=";
   };
 
   patches = [
@@ -58,6 +59,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     ase
     gemmi
+    gsd
     pycifrw
     pytest-doctestplus
     pytestCheckHook
