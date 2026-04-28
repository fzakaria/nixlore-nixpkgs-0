From: "Ben C" <ben@bwc9876.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] owmods-gui: 0.15.4 -> 0.15.6
Date: Tue, 28 Apr 2026 19:26:46 +0000
Message-ID: <514516.patch.3acc323bb3f0@nixpkgs.nixlore.dev>
In-Reply-To: <514516@nixpkgs.nixlore.dev>
References: <514516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514516/commits/3acc323bb3f0ffeb670475e5d2bf3d75a1a3dd7f
X-GitHub-Login: Bwc9876
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owmods-gui/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ow/owmods-gui/package.nix b/pkgs/by-name/ow/owmods-gui/package.nix
index e195e9702fa9..16110dc08277 100644
--- a/pkgs/by-name/ow/owmods-gui/package.nix
+++ b/pkgs/by-name/ow/owmods-gui/package.nix
@@ -18,16 +18,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "owmods-gui";
-  version = "0.15.4";
+  version = "0.15.6";
 
   src = fetchFromGitHub {
     owner = "ow-mods";
     repo = "ow-mod-man";
     tag = "gui_v${finalAttrs.version}";
-    hash = "sha256-1m648o9hm7j/etNNhGy2Yq9paz6ZHWDxVBLGdzGMbZQ=";
+    hash = "sha256-2jf9yjvWvE6If2ChdbgdLwSJtyj4AYSKkV9E7jgQ3G8=";
   };
 
-  cargoHash = "sha256-/id7DC3W22musOI4r4b0RPqSnIQVn1yHYLZcTilShVk=";
+  cargoHash = "sha256-UsqkamsWyJ+SUOD8Ab0wZIfcL6NBe0kKbLXSm7rFOGM=";
 
   buildNoDefaultFeatures = true;
   buildFeatures = [
@@ -64,7 +64,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         src = "${finalAttrs.src}/owmods_gui/frontend";
 
         packageJSON = "${finalAttrs.src}/owmods_gui/frontend/package.json";
-        npmDepsHash = "sha256-PDpL8Cdl6U17wPBGmyg5kYP5zh1NXRPVnaW4WrFD3oM=";
+        npmDepsHash = "sha256-Ske3EFiLDPMLI2ln65pZL22pExT/OfT0v0x+TxiZjQo=";
 
         postBuild = ''
           cp -r ../dist/ $out
