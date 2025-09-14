From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] commitizen: 4.8.3 -> 4.9.1
Date: Sun, 14 Sep 2025 17:48:19 +0000
Message-ID: <442960.patch.0616a7c13933@nixpkgs.nixlore.dev>
In-Reply-To: <442960@nixpkgs.nixlore.dev>
References: <442960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442960/commits/0616a7c13933be18d32c480624db691dd59582f0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/commitizen-tools/commitizen/compare/v4.8.3...v4.9.1

Changelog: https://github.com/commitizen-tools/commitizen/blob/v4.9.1/CHANGELOG.md
---
 pkgs/by-name/co/commitizen/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/commitizen/package.nix b/pkgs/by-name/co/commitizen/package.nix
index 70594cfb5193..a6c02ab71f05 100644
--- a/pkgs/by-name/co/commitizen/package.nix
+++ b/pkgs/by-name/co/commitizen/package.nix
@@ -12,14 +12,14 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "commitizen";
-  version = "4.8.3";
+  version = "4.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "commitizen-tools";
     repo = "commitizen";
     tag = "v${version}";
-    hash = "sha256-ukmLvv1/Ez04UhwXcb5QYiVWXCV7LvYd13Go6ASxsxI=";
+    hash = "sha256-vHA+TvKs9TOu/0/FpxLHHbDgshQFhP9Dwe6ZMnUOBKc=";
   };
 
   pythonRelaxDeps = [
@@ -37,6 +37,7 @@ python3Packages.buildPythonPackage rec {
     charset-normalizer
     colorama
     decli
+    deprecated
     importlib-metadata
     jinja2
     packaging
@@ -51,7 +52,6 @@ python3Packages.buildPythonPackage rec {
   ]
   ++ (with python3Packages; [
     argcomplete
-    deprecated
     py
     pytest-freezer
     pytest-mock
