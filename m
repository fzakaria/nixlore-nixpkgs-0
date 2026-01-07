From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytibber: 0.34.0 -> 0.34.1
Date: Wed, 07 Jan 2026 11:27:28 +0000
Message-ID: <477710.patch.d1713714e55a@nixpkgs.nixlore.dev>
In-Reply-To: <477710@nixpkgs.nixlore.dev>
References: <477710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477710/commits/d1713714e55af4e4385223dd0192541b5551b55f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Danielhiversen/pyTibber/compare/0.34.0...0.34.1

Changelog: https://github.com/Danielhiversen/pyTibber/releases/tag/0.34.1
---
 pkgs/development/python-modules/pytibber/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytibber/default.nix b/pkgs/development/python-modules/pytibber/default.nix
index 3b7ff6f3087c..552bc5dcf9ec 100644
--- a/pkgs/development/python-modules/pytibber/default.nix
+++ b/pkgs/development/python-modules/pytibber/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "pytibber";
-  version = "0.34.0";
+  version = "0.34.1";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -22,11 +22,15 @@ buildPythonPackage rec {
     owner = "Danielhiversen";
     repo = "pyTibber";
     tag = version;
-    hash = "sha256-xL/6obdpAH2+OsuapUnqqfDLrSoDRuDut0+7Ex7SgZU=";
+    hash = "sha256-LfEAn5kCRGUtliHug1ME+ds5AlKKJhZjcnGBcokHPLI=";
   };
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "gql"
+  ];
+
   dependencies = [
     aiohttp
     gql
