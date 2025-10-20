From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dprint-plugins.dprint-plugin-json: 0.20.0 -> 0.21.0
Date: Mon, 20 Oct 2025 17:11:45 +0000
Message-ID: <453911.patch.95abe183d630@nixpkgs.nixlore.dev>
In-Reply-To: <453911@nixpkgs.nixlore.dev>
References: <453911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453911/commits/95abe183d6303a6d65166df19f5d711e51584ec3
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd6bc56474d8334801f4d6322afb8a17bc5bc2d6)
---
 pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix
index 01b0c1bdfaa3..5550c8faa1bc 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix
@@ -1,7 +1,7 @@
 { mkDprintPlugin }:
 mkDprintPlugin {
-  description = "JSON/JSONC code formatter.";
-  hash = "sha256-uFcFLi9aYsBrAqkhFmg9GI+LKiV19LxdNjxQ85EH9To=";
+  description = "JSON/JSONC code formatter";
+  hash = "sha256-GIoIkW7szyQU4GyLUdj0TTaV8FWg1jzvOerOChHiR7w=";
   initConfig = {
     configExcludes = [ "**/*-lock.json" ];
     configKey = "json";
@@ -9,6 +9,6 @@ mkDprintPlugin {
   };
   pname = "dprint-plugin-json";
   updateUrl = "https://plugins.dprint.dev/dprint/json/latest.json";
-  url = "https://plugins.dprint.dev/json-0.20.0.wasm";
-  version = "0.20.0";
+  url = "https://plugins.dprint.dev/json-0.21.0.wasm";
+  version = "0.21.0";
 }
