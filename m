From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypdfium2: 5.14.0 -> 5.15.2
Date: Thu, 12 Nov 2026 17:29:11 +0000
Message-ID: <587275.patch.ea81bbd9b585@nixpkgs.nixlore.dev>
In-Reply-To: <587275@nixpkgs.nixlore.dev>
References: <587275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587275/commits/ea81bbd9b58533a5288b64b73340e20754dcd960
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypdfium2/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
index 75b8c8e9b016..258c72062475 100644
--- a/pkgs/development/python-modules/pypdfium2/default.nix
+++ b/pkgs/development/python-modules/pypdfium2/default.nix
@@ -29,13 +29,13 @@ let
   ctypesgen = fetchFromGitHub {
     owner = "pypdfium2-team";
     repo = "ctypesgen";
-    rev = "4ddc2b2cdc4daefb0be450e8b5152e11337e9e3c";
-    hash = "sha256-S98kIimLZa3wJ5aKlADYOkqxsOhUlLqLHogC7Id0vVo=";
+    rev = "4f5d6e46aa40bb6bc55c5377434eee75ec0ef346";
+    hash = "sha256-2+JEjAWGK1lCPeLX4BAIiIXlQo7+OgZ8oh6plwfrHuY=";
   };
 in
 buildPythonPackage rec {
   pname = "pypdfium2";
-  version = "5.14.0";
+  version = "5.15.2";
   pyproject = true;
 
   # Use GitHub because the PyPI source distribution excludes the test suite.
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     owner = "pypdfium2-team";
     repo = "pypdfium2";
     tag = version;
-    hash = "sha256-KnZkIbV1ke0tL+VdUOkHElZXVrJixNBBoD0fpLPHNbY=";
+    hash = "sha256-xomIK2uW7xdBd9zaXblUWqwb0mpfGSsbLwr+kV4ZHU0=";
   };
 
   build-system = [
