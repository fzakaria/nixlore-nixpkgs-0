From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.atomman: 1.5.0 -> 1.5.2
Date: Sun, 21 Sep 2025 07:37:25 +0000
Message-ID: <444887.patch.6eae6b3e4ac2@nixpkgs.nixlore.dev>
In-Reply-To: <444887@nixpkgs.nixlore.dev>
References: <444887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444887/commits/6eae6b3e4ac2be1baa51d94621e6bcdaabfb4e40
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/usnistgov/atomman/compare/v1.5.0...v1.5.2

Changelog: https://github.com/usnistgov/atomman/blob/refs/tags/v1.5.2/UPDATES.rst
---
 pkgs/development/python-modules/atomman/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/atomman/default.nix b/pkgs/development/python-modules/atomman/default.nix
index 58da8ec41364..62bcb17be2cd 100644
--- a/pkgs/development/python-modules/atomman/default.nix
+++ b/pkgs/development/python-modules/atomman/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "atomman";
-  version = "1.5.0";
+  version = "1.5.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     owner = "usnistgov";
     repo = "atomman";
     tag = "v${version}";
-    hash = "sha256-NFv811grKNZcC5RrC371k0kK/pPYLg3V0cnr+gX7Cnw=";
+    hash = "sha256-UmvMYVM1YmLvSaVLzWHdxYpRU+Z3z65cy7mfmDZfDG0=";
   };
 
   build-system = [
