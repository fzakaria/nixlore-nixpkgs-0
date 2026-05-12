From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] various: python3Pacakges -> python3Packages typo
Date: Tue, 12 May 2026 05:03:51 +0000
Message-ID: <519258.patch.5e356b27d141@nixpkgs.nixlore.dev>
In-Reply-To: <519258@nixpkgs.nixlore.dev>
References: <519258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519258/commits/5e356b27d1413976c710eff61f4f4fb36b30184d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ad/adios2/package.nix         | 2 +-
 pkgs/by-name/ca/catalyst/package.nix       | 2 +-
 pkgs/by-name/ka/kahip/package.nix          | 2 +-
 pkgs/development/libraries/vtk/generic.nix | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ad/adios2/package.nix b/pkgs/by-name/ad/adios2/package.nix
index 65afc33e2528..8ede82c56e5f 100644
--- a/pkgs/by-name/ad/adios2/package.nix
+++ b/pkgs/by-name/ad/adios2/package.nix
@@ -126,7 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs =
     lib.optional mpiSupport mpi
-    # create meta package providing dist-info for python3Pacakges.adios2
+    # create meta package providing dist-info for python3Packages.adios2
     ++ lib.optional pythonSupport (
       python3Packages.mkPythonMetaPackage {
         inherit (finalAttrs) pname version meta;
diff --git a/pkgs/by-name/ca/catalyst/package.nix b/pkgs/by-name/ca/catalyst/package.nix
index b0e0c1ca8c52..fd2d059c4d4d 100644
--- a/pkgs/by-name/ca/catalyst/package.nix
+++ b/pkgs/by-name/ca/catalyst/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   propagatedBuildInputs =
-    # create meta package providing dist-info for python3Pacakges.catalyst that common cmake build does not do
+    # create meta package providing dist-info for python3Packages.catalyst that common cmake build does not do
     lib.optional pythonSupport (
       python3Packages.mkPythonMetaPackage {
         inherit (finalAttrs) pname version meta;
diff --git a/pkgs/by-name/ka/kahip/package.nix b/pkgs/by-name/ka/kahip/package.nix
index 463b8af72831..9c288e465d9d 100644
--- a/pkgs/by-name/ka/kahip/package.nix
+++ b/pkgs/by-name/ka/kahip/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional pythonSupport python3Packages.pybind11
   ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
-  # create meta package providing dist-info for python3Pacakges.kahip that common cmake build does not do
+  # create meta package providing dist-info for python3Packages.kahip that common cmake build does not do
   propagatedBuildInputs = lib.optional pythonSupport (
     python3Packages.mkPythonMetaPackage {
       inherit (finalAttrs) pname version meta;
diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 2c55cb56a380..7b9245392fd6 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -219,7 +219,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     gl2ps
   ]
-  # create meta package providing dist-info for python3Pacakges.vtk that common cmake build does not do
+  # create meta package providing dist-info for python3Packages.vtk that common cmake build does not do
   ++ lib.optionals pythonSupport [
     (python3Packages.mkPythonMetaPackage {
       inherit (finalAttrs) pname version meta;
