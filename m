From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/27] martin: prepare for structuredAttrs
Date: Fri, 19 Dec 2025 15:54:49 +0000
Message-ID: <472429.patch.e15ffd255da2@nixpkgs.nixlore.dev>
In-Reply-To: <472429@nixpkgs.nixlore.dev>
References: <472429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472429/commits/e15ffd255da2b4cd487ee3cd6bb75556f352758e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/martin/package.nix | 54 +++++++++++++++---------------
 1 file changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/ma/martin/package.nix b/pkgs/by-name/ma/martin/package.nix
index 5a6e76ae2ce0..dd2596a01ffe 100644
--- a/pkgs/by-name/ma/martin/package.nix
+++ b/pkgs/by-name/ma/martin/package.nix
@@ -24,33 +24,33 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [ openssl ];
 
   checkFlags = [
-    "--skip function_source_schemas"
-    "--skip function_source_tile"
-    "--skip function_source_tilejson"
-    "--skip pg_get_function_tiles"
-    "--skip pg_get_function_source_ok_rewrite"
-    "--skip pg_get_function_source_ok"
-    "--skip pg_get_composite_source_tile_minmax_zoom_ok"
-    "--skip pg_get_function_source_query_params_ok"
-    "--skip pg_get_composite_source_tile_ok"
-    "--skip pg_get_catalog"
-    "--skip pg_get_composite_source_ok"
-    "--skip pg_get_health_returns_ok"
-    "--skip pg_get_table_source_ok"
-    "--skip pg_get_table_source_rewrite"
-    "--skip pg_null_functions"
-    "--skip utils::test_utils::tests::test_bad_os_str"
-    "--skip utils::test_utils::tests::test_get_env_str"
-    "--skip pg_get_table_source_multiple_geom_tile_ok"
-    "--skip pg_get_table_source_tile_minmax_zoom_ok"
-    "--skip pg_tables_feature_id"
-    "--skip pg_get_table_source_tile_ok"
-    "--skip table_source_schemas"
-    "--skip tables_srid_ok"
-    "--skip tables_tile_ok"
-    "--skip table_source"
-    "--skip tables_tilejson"
-    "--skip tables_multiple_geom_ok"
+    "--skip=function_source_schemas"
+    "--skip=function_source_tile"
+    "--skip=function_source_tilejson"
+    "--skip=pg_get_function_tiles"
+    "--skip=pg_get_function_source_ok_rewrite"
+    "--skip=pg_get_function_source_ok"
+    "--skip=pg_get_composite_source_tile_minmax_zoom_ok"
+    "--skip=pg_get_function_source_query_params_ok"
+    "--skip=pg_get_composite_source_tile_ok"
+    "--skip=pg_get_catalog"
+    "--skip=pg_get_composite_source_ok"
+    "--skip=pg_get_health_returns_ok"
+    "--skip=pg_get_table_source_ok"
+    "--skip=pg_get_table_source_rewrite"
+    "--skip=pg_null_functions"
+    "--skip=utils::test_utils::tests::test_bad_os_str"
+    "--skip=utils::test_utils::tests::test_get_env_str"
+    "--skip=pg_get_table_source_multiple_geom_tile_ok"
+    "--skip=pg_get_table_source_tile_minmax_zoom_ok"
+    "--skip=pg_tables_feature_id"
+    "--skip=pg_get_table_source_tile_ok"
+    "--skip=table_source_schemas"
+    "--skip=tables_srid_ok"
+    "--skip=tables_tile_ok"
+    "--skip=table_source"
+    "--skip=tables_tilejson"
+    "--skip=tables_multiple_geom_ok"
   ];
 
   meta = {
