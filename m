From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.cle: 10.0.5 -> 10.0.7
Date: Mon, 16 Nov 2026 22:48:06 +0000
Message-ID: <589217.patch.7f51ad7107b8@nixpkgs.nixlore.dev>
In-Reply-To: <589217@nixpkgs.nixlore.dev>
References: <589217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589217/commits/7f51ad7107b82044f39ef8ec5bd367a67e852d47
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/angr/cle/compare/v10.0.7...v10.0.7
---
 pkgs/development/python-modules/cle/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cle/default.nix b/pkgs/development/python-modules/cle/default.nix
index 5a3a9cde598f..f8ef6302daeb 100644
--- a/pkgs/development/python-modules/cle/default.nix
+++ b/pkgs/development/python-modules/cle/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
   pname = "cle";
   # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
   # nixpkgs-update: no auto update
-  version = "10.0.5";
+  version = "10.0.7";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
     owner = "angr";
     repo = "cle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sOwZfl77pPqP4Gp07r9Ydw9KO1Mk5T+7jmjMQBiZs34=";
+    hash = "sha256-c8c4cYf8faVbZAWWMTZp3fGxkS6CJeA/VgiSCssKBSY=";
   };
 
   pythonRelaxDeps = [ "arpy" ];
@@ -80,6 +80,9 @@ buildPythonPackage (finalAttrs: {
     "test_debug_symbol_paths_nonexistent_path"
     "test_debug_symbol_paths_symbol_store_layout"
     "test_pdb"
+    # Missing file
+    "test_relocatable_object_empty"
+    "test_arm"
   ];
 
   pythonImportsCheck = [ "cle" ];
