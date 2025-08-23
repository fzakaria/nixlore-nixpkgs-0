From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pdal: re-enable disabled tests
Date: Sat, 23 Aug 2025 10:45:47 +0000
Message-ID: <436159.patch.5bee35852445@nixpkgs.nixlore.dev>
In-Reply-To: <436159@nixpkgs.nixlore.dev>
References: <436159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436159/commits/5bee35852445593c8c8bd15f295f9545958ddb85
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdal/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/pd/pdal/package.nix b/pkgs/by-name/pd/pdal/package.nix
index 79523475f213..db82e1efbf15 100644
--- a/pkgs/by-name/pd/pdal/package.nix
+++ b/pkgs/by-name/pd/pdal/package.nix
@@ -112,15 +112,6 @@ stdenv.mkDerivation (finalAttrs: {
     "pdal_io_e57_write_test"
     "pdal_io_stac_reader_test"
 
-    # Segfault
-    "pdal_io_hdf_reader_test"
-
-    # Failure
-    "pdal_app_plugin_test"
-
-    # Removed in GDAL 3.11
-    "pdal_io_gdal_writer_test"
-
     # Require data to be downloaded from Internet
     "pdal_io_copc_reader_test"
   ];
