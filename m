From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cartopy: 0.25.0.post2 -> 0.26.0
Date: Sat, 26 Sep 2026 16:19:21 +0000
Message-ID: <567202.patch.89810bd971c2@nixpkgs.nixlore.dev>
In-Reply-To: <567202@nixpkgs.nixlore.dev>
References: <567202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567202/commits/89810bd971c2d6b37d13d530fcf40535a52fc4f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cartopy/default.nix        | 34 ++-----------------
 1 file changed, 2 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/python-modules/cartopy/default.nix b/pkgs/development/python-modules/cartopy/default.nix
index 0df39bf4cf96..5af5274ce5a3 100644
--- a/pkgs/development/python-modules/cartopy/default.nix
+++ b/pkgs/development/python-modules/cartopy/default.nix
@@ -35,7 +35,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cartopy";
-  version = "0.25.0.post2";
+  version = "0.26.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -43,7 +43,7 @@ buildPythonPackage (finalAttrs: {
     owner = "SciTools";
     repo = "cartopy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N5cE+VKux5Wu2CtGujuMy3UA1fZBFkD+Fin/rb4rtUM=";
+    hash = "sha256-oOLcCMBKJNfOCqIdjGG0vB/7rJf3mw+t4HZ60RuiXk8=";
   };
 
   build-system = [
@@ -102,36 +102,6 @@ buildPythonPackage (finalAttrs: {
     "natural_earth"
   ];
 
-  disabledTests = [
-    # Numerical errors. Example:
-    #   AssertionError: Arrays are not almost equal to 4 decimals
-    "test_LatitudeFormatter_mercator"
-    "test_cursor_values"
-    "test_default"
-    "test_extents"
-    "test_geoaxes_no_subslice"
-    "test_geoaxes_set_boundary_clipping"
-    "test_get_extent"
-    "test_gridliner_labels_zoom"
-    "test_infinite_loop_bounds"
-    "test_invalid_xy_domain_corner"
-    "test_invalid_y_domain"
-    "test_osgb_vals"
-    "test_pcolormesh_datalim"
-    "test_plot_after_contour_doesnt_shrink"
-    "test_sweep"
-    "test_tiny_point_between_boundary_points"
-    "test_transform_point"
-    "test_with_transform"
-
-    # Failed: Error: Image files did not match.
-    "test_background_img"
-    "test_gridliner_constrained_adjust_datalim"
-    "test_imshow"
-    "test_pil_Image"
-    "test_stock_img"
-  ];
-
   meta = {
     description = "Process geospatial data to create maps and perform analyses";
     homepage = "https://scitools.org.uk/cartopy/docs/latest/";
