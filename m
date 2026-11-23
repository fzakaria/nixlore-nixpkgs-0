From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pydantic-core: 2.46.4 -> 2.50.5
Date: Mon, 23 Nov 2026 02:46:27 +0000
Message-ID: <591947.patch.2b0fb8dea771@nixpkgs.nixlore.dev>
In-Reply-To: <591947@nixpkgs.nixlore.dev>
References: <591947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591947/commits/2b0fb8dea7715bcb179cbd3dfc5d43cc31aefdd8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pydantic/pydantic/compare/core-v2.46.4...core-v2.50.5
(cherry picked from commit 00dcd05cda179b767df7db9aa9e692dc71bc39f6)
---
 pkgs/development/python-modules/pydantic-core/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-core/default.nix b/pkgs/development/python-modules/pydantic-core/default.nix
index fdb5c4e29970..2729528e6407 100644
--- a/pkgs/development/python-modules/pydantic-core/default.nix
+++ b/pkgs/development/python-modules/pydantic-core/default.nix
@@ -8,6 +8,7 @@
   hypothesis,
   inline-snapshot,
   pytest-benchmark,
+  pytest-examples,
   pytest-run-parallel,
   pytest-timeout,
   pytest-mock,
@@ -19,14 +20,14 @@
 let
   pydantic-core = buildPythonPackage rec {
     pname = "pydantic-core";
-    version = "2.46.4";
+    version = "2.50.5";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "pydantic";
       repo = "pydantic";
       tag = "core-v${version}";
-      hash = "sha256-G4Xo6BF6tOn4g/qG3RNDP3/+lYnCOuw3AB1OrVOGcSA=";
+      hash = "sha256-RZ70cbRbA+fNAgzZdEQbklTICmvvtz0oD53ZqUCQPzg=";
     };
 
     sourceRoot = "${src.name}/pydantic-core";
@@ -38,7 +39,7 @@ let
         src
         sourceRoot
         ;
-      hash = "sha256-5L317YTV7/Bc/YJLLzc745oJntiYkcZupdeUxiQwcOU=";
+      hash = "sha256-D1oZbsjTEh6f4Quo9bBEz5WtB4L+zeQPxxqDkC8w5Vc=";
     };
 
     nativeBuildInputs = [
@@ -65,6 +66,7 @@ let
       pytest-timeout
       dirty-equals
       pytest-benchmark
+      pytest-examples
       pytest-mock
       pytest-run-parallel
       typing-inspection
