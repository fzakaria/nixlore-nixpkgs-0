From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trailbase: 0.32.2 -> 0.33.22
Date: Sat, 26 Sep 2026 22:46:55 +0000
Message-ID: <567264.patch.4996bf47f832@nixpkgs.nixlore.dev>
In-Reply-To: <567264@nixpkgs.nixlore.dev>
References: <567264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567264/commits/4996bf47f83287b4bece86f49858a488c02eca23
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trailbase/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/trailbase/package.nix b/pkgs/by-name/tr/trailbase/package.nix
index 34acc80e873b..fbaa0177a568 100644
--- a/pkgs/by-name/tr/trailbase/package.nix
+++ b/pkgs/by-name/tr/trailbase/package.nix
@@ -21,7 +21,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "trailbase";
-  version = "0.32.2";
+  version = "0.33.22";
 
   __structuredAttrs = true;
 
@@ -29,11 +29,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "trailbaseio";
     repo = "trailbase";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b+HtxTg9UN5uvix9FkzRnRr7eP6dLVGz0v8UPqeTqaM=";
+    hash = "sha256-RG3/JvsIyOxT6E/yxNvpmnaUAhhImnQY2U9tDbiEr48=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-RUbP49jXJj8UC2Sww0UlH8uyEpkshi2gewNqZ7XYeG4=";
+  cargoHash = "sha256-JDeIqUKKNdVqtjKl/3RTCfbOycIhJzOtORCU2pEssP8=";
 
   patches = [ ./skip-pnpm-install.patch ];
 
@@ -53,7 +53,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-ue2hqveVMWEIB9GUD3NCohPO2VW2G+17L/OqLhz6UeE=";
+    hash = "sha256-Au7sk21kljyzhIVGeUVjKX68CatQI5Zaflr/1KpR2SE=";
   };
 
   # wasmtime's cargo-auditable build is broken:
