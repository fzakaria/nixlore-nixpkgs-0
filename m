From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] dprint-plugins.dprint-plugin-biome: 0.9.1 -> 0.9.2
Date: Fri, 26 Sep 2025 08:19:12 +0000
Message-ID: <446272.patch.a79de6498d83@nixpkgs.nixlore.dev>
In-Reply-To: <446272@nixpkgs.nixlore.dev>
References: <446272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446272/commits/a79de6498d83c045fddb912b4750815342001de1
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7b0eb3572152722e09365d6f332615d455041351)
---
 pkgs/by-name/dp/dprint/plugins/dprint-plugin-biome.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-biome.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-biome.nix
index 651a0ab33dcd..313482cc53d5 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-biome.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-biome.nix
@@ -1,7 +1,7 @@
 { mkDprintPlugin }:
 mkDprintPlugin {
-  description = "Biome (JS/TS) wrapper plugin.";
-  hash = "sha256-CqsBSzhUD5OUqyXNIl2T8yb/QngR3ept1kTMUKu7vuc=";
+  description = "Biome (JS/TS) wrapper plugin";
+  hash = "sha256-6F1yeyZo5eeOudPFMFepez2ridvgMywydVKxB997D+A=";
   initConfig = {
     configExcludes = [ "**/node_modules" ];
     configKey = "biome";
@@ -16,6 +16,6 @@ mkDprintPlugin {
   };
   pname = "dprint-plugin-biome";
   updateUrl = "https://plugins.dprint.dev/dprint/biome/latest.json";
-  url = "https://plugins.dprint.dev/biome-0.9.1.wasm";
-  version = "0.9.1";
+  url = "https://plugins.dprint.dev/biome-0.9.2.wasm";
+  version = "0.9.2";
 }
