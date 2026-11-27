From: "Benoit de Chezelles" <benoit.dechezelles@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shtab: 1.11.0 -> 1.14.0
Date: Fri, 27 Nov 2026 17:37:25 +0000
Message-ID: <594273.patch.08bb4e2bc8f7@nixpkgs.nixlore.dev>
In-Reply-To: <594273@nixpkgs.nixlore.dev>
References: <594273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594273/commits/08bb4e2bc8f7af2c745b32558185e1ac43039145
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shtab/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shtab/default.nix b/pkgs/development/python-modules/shtab/default.nix
index e6a8548f8a64..7e581a33bd74 100644
--- a/pkgs/development/python-modules/shtab/default.nix
+++ b/pkgs/development/python-modules/shtab/default.nix
@@ -10,20 +10,21 @@
   setuptools-scm,
   versionCheckHook,
   bashInteractive,
+  click,
   fish,
   zsh,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "shtab";
-  version = "1.11.0";
+  version = "1.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tqdm";
     repo = "shtab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mbki7g0BuMfrSa107nXuvySbxp1AVhGfWFJSVQe6sYE=";
+    hash = "sha256-yC3Vadfx/LxsG6bqNRrSDggqYjd/8BSYvhfVHbl/7Cs=";
   };
 
   nativeBuildInputs = [
@@ -34,6 +35,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     bashInteractive
+    click
     fish
     pytestCheckHook
     pytest-cov-stub
