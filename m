From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python3Packages.shtab:_1.11.0_=E2=86=92_1.14.1?=
Date: Mon, 02 Nov 2026 15:45:35 +0000
Message-ID: <582286.patch.59d99ce03119@nixpkgs.nixlore.dev>
In-Reply-To: <582286@nixpkgs.nixlore.dev>
References: <582286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582286/commits/59d99ce03119e31f4cb3610cb12f7f5286f0c4cc
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shtab/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shtab/default.nix b/pkgs/development/python-modules/shtab/default.nix
index e6a8548f8a64..6d293e0d90f3 100644
--- a/pkgs/development/python-modules/shtab/default.nix
+++ b/pkgs/development/python-modules/shtab/default.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   buildPythonPackage,
   fetchFromGitHub,
+  click,
   installShellFiles,
   pytestCheckHook,
   pytest-cov-stub,
@@ -16,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "shtab";
-  version = "1.11.0";
+  version = "1.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tqdm";
     repo = "shtab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mbki7g0BuMfrSa107nXuvySbxp1AVhGfWFJSVQe6sYE=";
+    hash = "sha256-y/7bk2VC66Zs9l298XiDQUeiDoo20DcSuNhQn0Jf2/o=";
   };
 
   nativeBuildInputs = [
@@ -34,6 +35,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     bashInteractive
+    click
     fish
     pytestCheckHook
     pytest-cov-stub
