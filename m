From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textnets: 0.10.3 -> 0.10.4
Date: Sat, 01 Nov 2025 17:58:29 +0000
Message-ID: <457596.patch.905ddb5e0e0c@nixpkgs.nixlore.dev>
In-Reply-To: <457596@nixpkgs.nixlore.dev>
References: <457596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457596/commits/905ddb5e0e0c268093bdee2ebe31e80ebe2b2114
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jboynyc/textnets/compare/v0.10.3...v0.10.4

Changelog: https://github.com/jboynyc/textnets/blob/v0.10.4/HISTORY.rst
---
 pkgs/development/python-modules/textnets/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/textnets/default.nix b/pkgs/development/python-modules/textnets/default.nix
index 3456f1b11050..cdf31e786afc 100644
--- a/pkgs/development/python-modules/textnets/default.nix
+++ b/pkgs/development/python-modules/textnets/default.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
 
   # build-system
-  cython_0,
+  cython,
   pdm-backend,
   setuptools,
 
@@ -29,24 +29,23 @@
 
 buildPythonPackage rec {
   pname = "textnets";
-  version = "0.10.3";
+  version = "0.10.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jboynyc";
     repo = "textnets";
     tag = "v${version}";
-    hash = "sha256-BK0bBoe6GrZpVL4HvTwzRlXRWXfKdYJDhLD2UQctTjc=";
+    hash = "sha256-GbJH+6EqfP+miqpYitnBwNDO6uQQq3h9Fy58nVaF1vw=";
   };
 
   build-system = [
-    cython_0
+    cython
     pdm-backend
     setuptools
   ];
 
   pythonRelaxDeps = [
-    "pyarrow"
     "toolz"
   ];
 
