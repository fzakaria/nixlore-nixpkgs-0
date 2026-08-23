From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] python3Packages.vulture: 2.14 -> 2.16
Date: Sun, 23 Aug 2026 23:50:33 +0000
Message-ID: <555900.patch.bdd04fd7e822@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/bdd04fd7e822f287c0d3ce09cb35d16287aa2a2a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jendrikseipp/vulture/releases/tag/v2.16
---
 pkgs/development/python-modules/vulture/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/vulture/default.nix b/pkgs/development/python-modules/vulture/default.nix
index 2697107a10b0..846f01994414 100644
--- a/pkgs/development/python-modules/vulture/default.nix
+++ b/pkgs/development/python-modules/vulture/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage rec {
   pname = "vulture";
-  version = "2.14";
+  version = "2.16";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-y4J3kCoRON7qt5bsW+9wdqbgJIyjYHo/Pe4LbZ6bhBU=";
+    hash = "sha256-+Nn24q8DARZko8bCQMl2Wz85KRfTE1/dym1qaNNZ9xc=";
   };
 
   build-system = [ setuptools ];
@@ -28,11 +28,6 @@ buildPythonPackage rec {
     toml
   ];
 
-  disabledTestPaths = [
-    # missing pytype package/executable
-    "tests/test_pytype.py"
-  ];
-
   pythonImportsCheck = [ "vulture" ];
 
   meta = {
