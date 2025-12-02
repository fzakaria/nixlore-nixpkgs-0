From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-dactyl: 2.0.5 -> 2.0.7
Date: Tue, 02 Dec 2025 20:55:18 +0000
Message-ID: <467262.patch.a61e63d777b0@nixpkgs.nixlore.dev>
In-Reply-To: <467262@nixpkgs.nixlore.dev>
References: <467262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467262/commits/a61e63d777b03ad3ba559dd9f16c7b5564c77843
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iamkubi/pydactyl/compare/v2.0.5...v2.0.7

Changelog: https://github.com/iamkubi/pydactyl/releases/tag/v2.0.7
---
 pkgs/development/python-modules/py-dactyl/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/py-dactyl/default.nix b/pkgs/development/python-modules/py-dactyl/default.nix
index 7906828e1ba0..c5b669024b07 100644
--- a/pkgs/development/python-modules/py-dactyl/default.nix
+++ b/pkgs/development/python-modules/py-dactyl/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "py-dactyl";
-  version = "2.0.5";
+  version = "2.0.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iamkubi";
     repo = "pydactyl";
     tag = "v${version}";
-    hash = "sha256-yw5S4I4mtb9URnZ1So1nlZi4v7y0Nz4msx+8SwSi8N4=";
+    hash = "sha256-4WzQQs4WP5AwO8idZsP6J71CwnoD1ilC5Tpcepnf26c=";
   };
 
   build-system = [ setuptools ];
@@ -33,9 +33,7 @@ buildPythonPackage rec {
 
   disabledTests = [
     # upstream's tests are not fully maintained
-    "test_get_file_contents"
     "test_paginated_response_multipage_iterator"
-    "test_pterodactyl_client_debug_param"
   ];
 
   meta = {
