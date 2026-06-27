From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cssbeautifier: 1.15.4 -> 2.0.1
Date: Sat, 27 Jun 2026 04:25:37 +0000
Message-ID: <535900.patch.f6f55b1da729@nixpkgs.nixlore.dev>
In-Reply-To: <535900@nixpkgs.nixlore.dev>
References: <535900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535900/commits/f6f55b1da7292da352d455e71f3a1a6ecad637bb
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cssbeautifier/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cssbeautifier/default.nix b/pkgs/development/python-modules/cssbeautifier/default.nix
index b3c2267f95aa..65533d884fa0 100644
--- a/pkgs/development/python-modules/cssbeautifier/default.nix
+++ b/pkgs/development/python-modules/cssbeautifier/default.nix
@@ -5,17 +5,16 @@
   fetchPypi,
   jsbeautifier,
   setuptools,
-  six,
 }:
 
 buildPythonPackage rec {
   pname = "cssbeautifier";
-  version = "1.15.4";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-m7CNw/ZMEBoBZ38Sis8BkFkUz0Brr4dDTc3gW3TArPU=";
+    hash = "sha256-9hAsBYnIW+PBoBbO527jZh7kvV2ojUil+HCL+vZjriY=";
   };
 
   nativeBuildInputs = [ setuptools ];
@@ -23,7 +22,6 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     editorconfig
     jsbeautifier
-    six
   ];
 
   # Module has no tests
