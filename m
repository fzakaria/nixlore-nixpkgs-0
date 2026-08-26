From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ngff-zarr: 0.42.1 -> 0.43.0
Date: Wed, 26 Aug 2026 12:00:15 +0000
Message-ID: <556712.patch.84b80791993f@nixpkgs.nixlore.dev>
In-Reply-To: <556712@nixpkgs.nixlore.dev>
References: <556712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556712/commits/84b80791993f87ba80929ed38b94456a00996da4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fideus-labs/ngff-zarr/releases/tag/py-v0.43.0
---
 pkgs/development/python-modules/ngff-zarr/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ngff-zarr/default.nix b/pkgs/development/python-modules/ngff-zarr/default.nix
index 27fd145ade98..21817285c8ae 100644
--- a/pkgs/development/python-modules/ngff-zarr/default.nix
+++ b/pkgs/development/python-modules/ngff-zarr/default.nix
@@ -31,7 +31,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ngff-zarr";
-  version = "0.42.1";
+  version = "0.43.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -40,7 +40,7 @@ buildPythonPackage (finalAttrs: {
     owner = "fideus-labs";
     repo = "ngff-zarr";
     tag = "py-v${finalAttrs.version}";
-    hash = "sha256-gioxY26IPQr9f917wYm24ned1/iQyGbASlOFSwkYflE=";
+    hash = "sha256-sif/OhQ/bfnUd7wp5Y+eWqY7uv5peiAt4Zl/alWvGu0=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/py/";
@@ -153,6 +153,7 @@ buildPythonPackage (finalAttrs: {
     "test_tiff_file_to_ngff_images_with_channel_names"
     "test_tiff_file_to_ngff_images_with_channels"
     "test_tiff_file_to_ngff_images_with_ome_metadata"
+    "test_tiff_file_to_ngff_images_with_ome_translation"
     "test_tiff_file_to_ngff_images_with_partial_channel_names"
     "test_tiff_file_to_ngff_images_with_sample_axis"
     "test_tiff_file_to_ngff_images_without_channel_names"
