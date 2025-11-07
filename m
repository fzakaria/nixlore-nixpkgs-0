From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.jedi-language-server: 0.45.1 -> 0.46.0
Date: Fri, 07 Nov 2025 02:35:55 +0000
Message-ID: <459340.patch.32836b97f594@nixpkgs.nixlore.dev>
In-Reply-To: <459340@nixpkgs.nixlore.dev>
References: <459340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459340/commits/32836b97f5947950f8d4db06f40150f6d18d2b16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pappasam/jedi-language-server/compare/v0.45.1...v0.46.0

Changelog: https://github.com/pappasam/jedi-language-server/blob/v0.46.0/CHANGELOG.md
---
 .../jedi-language-server/default.nix             | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/jedi-language-server/default.nix b/pkgs/development/python-modules/jedi-language-server/default.nix
index 39156bb4aaf4..9d468fcd8cc0 100644
--- a/pkgs/development/python-modules/jedi-language-server/default.nix
+++ b/pkgs/development/python-modules/jedi-language-server/default.nix
@@ -11,9 +11,9 @@
   # dependencies
   docstring-to-markdown,
   jedi,
-  lsprotocol,
-  pydantic,
-  pygls,
+  lsprotocol_2025,
+  cattrs,
+  pygls_2,
 
   # tests
   pytestCheckHook,
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "jedi-language-server";
-  version = "0.45.1";
+  version = "0.46.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     owner = "pappasam";
     repo = "jedi-language-server";
     tag = "v${version}";
-    hash = "sha256-uO7+ui9FEeMF4sC/jI91px5wEWecvfJApogFMfwpPEs=";
+    hash = "sha256-8B/FYktdWtZvB8Us6zQ3gvx1MxJTzP2xyj1VhnM+Viw=";
   };
 
   build-system = [
@@ -42,9 +42,9 @@ buildPythonPackage rec {
   dependencies = [
     docstring-to-markdown
     jedi
-    lsprotocol
-    pydantic
-    pygls
+    lsprotocol_2025
+    cattrs
+    pygls_2
   ];
 
   nativeCheckInputs = [
