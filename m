From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ome-zarr: 0.13.0 -> 0.16.0
Date: Fri, 24 Apr 2026 05:13:09 +0000
Message-ID: <512996.patch.dec2db46db2f@nixpkgs.nixlore.dev>
In-Reply-To: <512996@nixpkgs.nixlore.dev>
References: <512996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512996/commits/dec2db46db2f84c18c6202d2718bf46942068b80
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ome/ome-zarr-py/compare/v0.13.0...v0.16.0

Changelog: https://github.com/ome/ome-zarr-py/releases/tag/v0.16.0
---
 pkgs/development/python-modules/ome-zarr/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ome-zarr/default.nix b/pkgs/development/python-modules/ome-zarr/default.nix
index 060e4c29be6f..980adf7d6864 100644
--- a/pkgs/development/python-modules/ome-zarr/default.nix
+++ b/pkgs/development/python-modules/ome-zarr/default.nix
@@ -10,6 +10,7 @@
   # dependencies
   aiohttp,
   dask,
+  deprecated,
   fsspec,
   numpy,
   rangehttpserver,
@@ -25,14 +26,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ome-zarr";
-  version = "0.13.0";
+  version = "0.16.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ome";
     repo = "ome-zarr-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bRksh6ZKqF6cL6XnWBsQRb4gRVxH/vutKtep6SyFo48=";
+    hash = "sha256-hrk+F1a1yJzaIb7G80sGdqeMb2POIAD2gLOfK57A22A=";
   };
 
   build-system = [
@@ -46,6 +48,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     aiohttp
     dask
+    deprecated
     fsspec
     numpy
     rangehttpserver
