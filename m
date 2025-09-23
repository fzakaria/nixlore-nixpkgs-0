From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/99] bepasty: 1.2.1 -> 1.2.2
Date: Tue, 23 Sep 2025 10:23:11 +0000
Message-ID: <445493.patch.d870782677cc@nixpkgs.nixlore.dev>
In-Reply-To: <445493@nixpkgs.nixlore.dev>
References: <445493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445493/commits/d870782677cc9823f7cc0bcc3b919d17a0bf4cee
X-GitHub-Login: edejong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bepasty/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/bepasty/package.nix b/pkgs/by-name/be/bepasty/package.nix
index 4c7c92a84d8d..c2b9e46d286a 100644
--- a/pkgs/by-name/be/bepasty/package.nix
+++ b/pkgs/by-name/be/bepasty/package.nix
@@ -27,7 +27,7 @@ in
 
 bepastyPython.pkgs.buildPythonPackage rec {
   pname = "bepasty";
-  version = "1.2.1";
+  version = "1.2.2";
   format = "pyproject";
 
   propagatedBuildInputs = with bepastyPython.pkgs; [
@@ -50,7 +50,7 @@ bepastyPython.pkgs.buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-08cyr2AruGAfHAwHHS8WMfJh7DBKymaYyz4AxI/ubkE=";
+    hash = "sha256-teazPj+IrgbVeUkWqgWhpIldgfCTbZYJAqn5Q5blcm8=";
   };
 
   nativeCheckInputs = with bepastyPython.pkgs; [
