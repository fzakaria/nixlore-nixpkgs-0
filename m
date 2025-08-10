From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-roborock: 2.29.1 -> 2.31.0
Date: Sun, 10 Aug 2025 12:18:28 +0000
Message-ID: <432511.patch.1aee25004f4f@nixpkgs.nixlore.dev>
In-Reply-To: <432511@nixpkgs.nixlore.dev>
References: <432511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432511/commits/1aee25004f4f0940bcdeaf65f8bc61b1791fb096
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/humbertogontijo/python-roborock/compare/refs/tags/v2.29.1...refs/tags/v2.31.0

Changelog: https://github.com/humbertogontijo/python-roborock/blob/v2.31.0/CHANGELOG.md
---
 pkgs/development/python-modules/python-roborock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-roborock/default.nix b/pkgs/development/python-modules/python-roborock/default.nix
index 991c25cfbcc6..3bd8c8c4aaa2 100644
--- a/pkgs/development/python-modules/python-roborock/default.nix
+++ b/pkgs/development/python-modules/python-roborock/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage rec {
   pname = "python-roborock";
-  version = "2.29.1";
+  version = "2.31.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -34,7 +34,7 @@ buildPythonPackage rec {
     owner = "humbertogontijo";
     repo = "python-roborock";
     tag = "v${version}";
-    hash = "sha256-6Y/nqgGZQgmgaMjdAcYEidhr2h913deWtBoWnQz966o=";
+    hash = "sha256-ploGkbKG7Lx2E13NnHoyMx4+cuqiELCfgigdEdVwlG8=";
   };
 
   postPatch = ''
