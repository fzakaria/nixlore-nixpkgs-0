From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3.pkgs.xarray: 2025.10.1 -> 2025.12.0
Date: Mon, 15 Dec 2025 17:13:41 +0000
Message-ID: <471078.patch.95dbcf76c094@nixpkgs.nixlore.dev>
In-Reply-To: <471078@nixpkgs.nixlore.dev>
References: <471078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471078/commits/95dbcf76c09443cca0fad14e61eb2e442b0cc4e8
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pydata/xarray/compare/v2025.10.1...v2025.12.0

Changelog: https://github.com/pydata/xarray/blob/v2025.12.0/doc/whats-new.rst
---
 pkgs/development/python-modules/xarray/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
index 3eb8f37d3bca..37488c13856c 100644
--- a/pkgs/development/python-modules/xarray/default.nix
+++ b/pkgs/development/python-modules/xarray/default.nix
@@ -38,7 +38,7 @@
 
 buildPythonPackage rec {
   pname = "xarray";
-  version = "2025.10.1";
+  version = "2025.12.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -47,7 +47,7 @@ buildPythonPackage rec {
     owner = "pydata";
     repo = "xarray";
     tag = "v${version}";
-    hash = "sha256-s69BMjglj8mSW4N1QlT6go4o7MEjk6Xs9s6wAc8hCBA=";
+    hash = "sha256-7MTZ/0BbJb3mg2FHvtsV+v4TsgoxD0Tpco7J4DgT/hY=";
   };
 
   postPatch = ''
@@ -101,11 +101,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlags = [
-    # [2025.10.0] ChainedAssignmentError: behaviour will change in pandas 3.0!
-    "-Wignore::FutureWarning"
-  ];
-
   pythonImportsCheck = [ "xarray" ];
 
   meta = {
