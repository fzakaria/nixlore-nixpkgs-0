From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pymatgen: remove superfluous optional-dependencies
Date: Fri, 20 Mar 2026 16:04:27 +0000
Message-ID: <501663.patch.030a70219103@nixpkgs.nixlore.dev>
In-Reply-To: <501663@nixpkgs.nixlore.dev>
References: <501663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501663/commits/030a7021910360d3774539e8712b68fbed267a0f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymatgen/default.nix          | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/development/python-modules/pymatgen/default.nix b/pkgs/development/python-modules/pymatgen/default.nix
index 09d7227c6f6c..a8aacff33e8d 100644
--- a/pkgs/development/python-modules/pymatgen/default.nix
+++ b/pkgs/development/python-modules/pymatgen/default.nix
@@ -36,11 +36,6 @@
   # optional-dependencies
   netcdf4,
   ase,
-  pytest,
-  pytest-cov,
-  invoke,
-  sphinx,
-  sphinx-rtd-theme,
   numba,
   vtk,
 
@@ -97,17 +92,6 @@ buildPythonPackage rec {
   optional-dependencies = {
     abinit = [ netcdf4 ];
     ase = [ ase ];
-    ci = [
-      pytest
-      pytest-cov
-      # pytest-split
-    ];
-    docs = [
-      invoke
-      sphinx
-      # sphinx_markdown_builder
-      sphinx-rtd-theme
-    ];
     electronic_structure = [
       # fdint
     ];
