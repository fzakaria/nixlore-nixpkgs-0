From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dprint-plugins.dprint-plugin-typescript: 0.95.8 -> 0.95.9
Date: Wed, 30 Jul 2025 06:55:14 +0000
Message-ID: <429543.patch.a221c91d445e@nixpkgs.nixlore.dev>
In-Reply-To: <429543@nixpkgs.nixlore.dev>
References: <429543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429543/commits/a221c91d445e3424b8d381da8fe929d294384772
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 44743bcb6dc8622eba2d4a4eff57f7f9fb443b57)
---
 .../dp/dprint/plugins/dprint-plugin-typescript.nix        | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-typescript.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-typescript.nix
index 9f86d13aa122..2bb161699272 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-typescript.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-typescript.nix
@@ -1,7 +1,7 @@
 { mkDprintPlugin }:
 mkDprintPlugin {
-  description = "TypeScript/JavaScript code formatter.";
-  hash = "sha256-u6DpQWhPyERphKmlXOTE6NW/08YzBDWgzWTJ4JLLAjE=";
+  description = "TypeScript/JavaScript code formatter";
+  hash = "sha256-hn2t1y09OGcCY2fUziogOqTmVWJmLvPUBAXOaU7hTj4=";
   initConfig = {
     configExcludes = [ "**/node_modules" ];
     configKey = "typescript";
@@ -16,6 +16,6 @@ mkDprintPlugin {
   };
   pname = "dprint-plugin-typescript";
   updateUrl = "https://plugins.dprint.dev/dprint/typescript/latest.json";
-  url = "https://plugins.dprint.dev/typescript-0.95.8.wasm";
-  version = "0.95.8";
+  url = "https://plugins.dprint.dev/typescript-0.95.9.wasm";
+  version = "0.95.9";
 }
