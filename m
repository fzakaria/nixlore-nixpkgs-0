From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python3Packages.libpysal:_4.13.0_=E2=86=92_4.14.1?=
Date: Wed, 11 Feb 2026 18:26:22 +0000
Message-ID: <489494.patch.4c839045799c@nixpkgs.nixlore.dev>
In-Reply-To: <489494@nixpkgs.nixlore.dev>
References: <489494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489494/commits/4c839045799cf94db35055ca2729d2999ddd5d25
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libpysal/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libpysal/default.nix b/pkgs/development/python-modules/libpysal/default.nix
index e3b11918a3cf..100f35e1f62d 100644
--- a/pkgs/development/python-modules/libpysal/default.nix
+++ b/pkgs/development/python-modules/libpysal/default.nix
@@ -8,6 +8,7 @@
   fiona,
   geodatasets,
   geopandas,
+  jinja2,
   numpy,
   packaging,
   pandas,
@@ -21,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "libpysal";
-  version = "4.13.0";
+  version = "4.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pysal";
     repo = "libpysal";
     tag = "v${version}";
-    hash = "sha256-lUaSUNNT2alfbBOjo59Dbjc3Yrkim3ZQHdLbxdrhDFw=";
+    hash = "sha256-epwviJtQ97MxUA4Gpw6SJceCdBPFXnZBF13A1HiJcOo=";
   };
 
   build-system = [ setuptools-scm ];
@@ -37,6 +38,7 @@ buildPythonPackage rec {
     beautifulsoup4
     fiona
     geopandas
+    jinja2
     numpy
     packaging
     pandas
