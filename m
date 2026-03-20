From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.arviz-base: remove superfluous optional-dependencies
Date: Fri, 20 Mar 2026 16:15:17 +0000
Message-ID: <501665.patch.9b3f11a32587@nixpkgs.nixlore.dev>
In-Reply-To: <501665@nixpkgs.nixlore.dev>
References: <501665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501665/commits/9b3f11a325878481da178d075aedf47709c4f7d6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/arviz-base/default.nix     | 46 -------------------
 1 file changed, 46 deletions(-)

diff --git a/pkgs/development/python-modules/arviz-base/default.nix b/pkgs/development/python-modules/arviz-base/default.nix
index 5ff4601940eb..2b673f93e9cb 100644
--- a/pkgs/development/python-modules/arviz-base/default.nix
+++ b/pkgs/development/python-modules/arviz-base/default.nix
@@ -12,25 +12,8 @@
   xarray,
 
   # optional-dependencies
-  black,
-  build,
-  isort,
-  mypy,
-  pre-commit,
-  cloudpickle,
   h5netcdf,
-  jupyter-sphinx,
-  myst-nb,
-  myst-parser,
-  numpydoc,
-  sphinx,
-  sphinx-book-theme,
-  sphinx-copybutton,
-  sphinx-design,
   netcdf4,
-  pytest,
-  pytest-cov,
-  scipy,
   zarr,
 
   # tests
@@ -61,41 +44,12 @@ buildPythonPackage (finalAttrs: {
   ];
 
   optional-dependencies = {
-    check = [
-      black
-      build
-      # docstub
-      isort
-      mypy
-      pre-commit
-    ];
-    ci = [
-      cloudpickle
-      pre-commit
-    ];
-    doc = [
-      h5netcdf
-      jupyter-sphinx
-      myst-nb
-      myst-parser
-      numpydoc
-      sphinx
-      sphinx-book-theme
-      sphinx-copybutton
-      sphinx-design
-    ];
     h5netcdf = [
       h5netcdf
     ];
     netcdf4 = [
       netcdf4
     ];
-    test = [
-      pytest
-      pytest-cov
-      scipy
-      xarray
-    ];
     zarr = [
       zarr
     ];
