From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dprint-plugins.dprint-plugin-json: 0.21.0 -> 0.21.1
Date: Fri, 02 Jan 2026 11:43:29 +0000
Message-ID: <476213.patch.847fe27a5363@nixpkgs.nixlore.dev>
In-Reply-To: <476213@nixpkgs.nixlore.dev>
References: <476213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476213/commits/847fe27a536370d09f8752cc9d651139f3af3e20
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f287d1e56cd143fb9a72d4b640ad5e1d4df66931)
---
 pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix
index 5550c8faa1bc..2060b3d9fd81 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix
@@ -1,7 +1,7 @@
 { mkDprintPlugin }:
 mkDprintPlugin {
   description = "JSON/JSONC code formatter";
-  hash = "sha256-GIoIkW7szyQU4GyLUdj0TTaV8FWg1jzvOerOChHiR7w=";
+  hash = "sha256-CetVbLXlgZcrBs6yxFNqkK4DK4TThL7qiDfJkYhFTN8=";
   initConfig = {
     configExcludes = [ "**/*-lock.json" ];
     configKey = "json";
@@ -9,6 +9,6 @@ mkDprintPlugin {
   };
   pname = "dprint-plugin-json";
   updateUrl = "https://plugins.dprint.dev/dprint/json/latest.json";
-  url = "https://plugins.dprint.dev/json-0.21.0.wasm";
-  version = "0.21.0";
+  url = "https://plugins.dprint.dev/json-0.21.1.wasm";
+  version = "0.21.1";
 }
