From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/76] python3Packages.fnv-hash-fast: 1.6.0 -> 2.0.2
Date: Mon, 30 Mar 2026 05:26:44 +0000
Message-ID: <504899.patch.e9bef8275b2c@nixpkgs.nixlore.dev>
In-Reply-To: <504899@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899/commits/e9bef8275b2c14eb8d3ac16faa9a949796aedd2f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/fnv-hash-fast/compare/v1.6.0...v2.0.2

Changelog: https://github.com/bdraco/fnv-hash-fast/blob/v2.0.2/CHANGELOG.md
---
 pkgs/development/python-modules/fnv-hash-fast/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/fnv-hash-fast/default.nix b/pkgs/development/python-modules/fnv-hash-fast/default.nix
index 864d3474c22d..6c8b6313dbe9 100644
--- a/pkgs/development/python-modules/fnv-hash-fast/default.nix
+++ b/pkgs/development/python-modules/fnv-hash-fast/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "fnv-hash-fast";
-  version = "1.6.0";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bdraco";
     repo = "fnv-hash-fast";
     tag = "v${version}";
-    hash = "sha256-1o/SwX9N+wBNVkihUuCYrJAEH28FxhKEhyOEK7tK1XE=";
+    hash = "sha256-wfiOI23LzdoTYl5/Wr/+3qvcJ3ce9ZrfETQXX1g6eIU=";
   };
 
   build-system = [
@@ -31,8 +31,6 @@ buildPythonPackage rec {
 
   dependencies = [ fnvhash ];
 
-  pythonRelaxDeps = [ "fnvhash" ];
-
   pythonImportsCheck = [ "fnv_hash_fast" ];
 
   nativeCheckInputs = [
