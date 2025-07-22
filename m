From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.ament-package: 0.17.2 -> 0.18.0
Date: Tue, 22 Jul 2025 17:10:30 +0000
Message-ID: <427513.patch.a43c32a072b0@nixpkgs.nixlore.dev>
In-Reply-To: <427513@nixpkgs.nixlore.dev>
References: <427513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427513/commits/a43c32a072b012e02756f53d1bc69b4c4dec566e
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ament-package/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/ament-package/default.nix b/pkgs/development/python-modules/ament-package/default.nix
index c67f28f5c6b2..8eebccb6b132 100644
--- a/pkgs/development/python-modules/ament-package/default.nix
+++ b/pkgs/development/python-modules/ament-package/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "ament-package";
-  version = "0.17.2";
+  version = "0.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ament";
     repo = "ament_package";
     tag = version;
-    hash = "sha256-+Jfj8mkvrpJnd3oPhOo2E5cvVO9ujez0mrpsj2taOOU=";
+    hash = "sha256-hwDHnx17pCL6oTRP5xuiQkFPp5XnwsXIcuUfuvcrMRw=";
   };
 
   build-system = [
@@ -30,9 +30,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "ament_package" ];
 
-  # Tests currently broken
-  doCheck = false;
-
   meta = {
     description = "The parser for the manifest files in the ament buildsystem";
     homepage = "https://github.com/ament/ament_package";
