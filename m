From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.prettytable: 3.16.0 -> 3.17.0
Date: Sat, 15 Nov 2025 18:34:41 +0000
Message-ID: <462002.patch.d3e774bf59ae@nixpkgs.nixlore.dev>
In-Reply-To: <462002@nixpkgs.nixlore.dev>
References: <462002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462002/commits/d3e774bf59ae57617e05b628c8a4d304774fc887
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jazzband/prettytable/compare/3.16.0...3.17.0

Changelog: https://github.com/jazzband/prettytable/releases/tag/3.17.0
---
 pkgs/development/python-modules/prettytable/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/prettytable/default.nix b/pkgs/development/python-modules/prettytable/default.nix
index cdd1e82a6635..82b9bd67d84a 100644
--- a/pkgs/development/python-modules/prettytable/default.nix
+++ b/pkgs/development/python-modules/prettytable/default.nix
@@ -11,22 +11,20 @@
   wcwidth,
 
   # tests
-  coverage,
-  pytest-cov-stub,
   pytest-lazy-fixtures,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "prettytable";
-  version = "3.16.0";
+  version = "3.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jazzband";
     repo = "prettytable";
     tag = version;
-    hash = "sha256-2x7Q1HiCACJfbgWkczy3dS+dkE1fUqJK4LtqB9f3CzY=";
+    hash = "sha256-MvKa6M2kfD3rUl+kxsD87ieBzmDtahoMQJUNWsofCBc=";
   };
 
   build-system = [
@@ -37,8 +35,6 @@ buildPythonPackage rec {
   dependencies = [ wcwidth ];
 
   nativeCheckInputs = [
-    coverage
-    pytest-cov-stub
     pytest-lazy-fixtures
     pytestCheckHook
   ];
