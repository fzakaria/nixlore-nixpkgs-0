From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytibber: 0.37.0 -> 0.37.1
Date: Thu, 16 Apr 2026 23:03:02 +0000
Message-ID: <510735.patch.09ceadef610c@nixpkgs.nixlore.dev>
In-Reply-To: <510735@nixpkgs.nixlore.dev>
References: <510735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510735/commits/09ceadef610c7155a99a1f5f1f356fdfc70bedb2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Danielhiversen/pyTibber/compare/0.37.0...0.37.1

Changelog: https://github.com/Danielhiversen/pyTibber/releases/tag/0.37.1
---
 pkgs/development/python-modules/pytibber/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pytibber/default.nix b/pkgs/development/python-modules/pytibber/default.nix
index 54d4e2cc0edd..d50969710471 100644
--- a/pkgs/development/python-modules/pytibber/default.nix
+++ b/pkgs/development/python-modules/pytibber/default.nix
@@ -12,22 +12,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytibber";
-  version = "0.37.0";
+  version = "0.37.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Danielhiversen";
     repo = "pyTibber";
     tag = finalAttrs.version;
-    hash = "sha256-NCHTSvwAJhRzruBZwPzieI5jqrRrugnDjgZHHiLXgbE=";
+    hash = "sha256-r2EaT1e9ztmtLXtO9Bpr6mXVXlZQW74G2nTTkJAeZEA=";
   };
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [
-    "gql"
-  ];
-
   dependencies = [
     aiohttp
     gql
