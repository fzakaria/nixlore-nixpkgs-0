From: "Weathercold" <weathercold.scr@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sillytavern: fix config path
Date: Fri, 31 Jul 2026 00:18:03 +0000
Message-ID: <547596.patch.dff39689c1f0@nixpkgs.nixlore.dev>
In-Reply-To: <547596@nixpkgs.nixlore.dev>
References: <547596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547596/commits/dff39689c1f0009342ddf2231d452abdd8eca4d3
X-GitHub-Login: Weathercold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The config path changed in a recent version
---
 nixos/modules/services/web-apps/sillytavern.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/sillytavern.nix b/nixos/modules/services/web-apps/sillytavern.nix
index 4108a6eb3ae8..06be0bf8b9d3 100644
--- a/nixos/modules/services/web-apps/sillytavern.nix
+++ b/nixos/modules/services/web-apps/sillytavern.nix
@@ -39,8 +39,8 @@ in
 
       configFile = lib.mkOption {
         type = lib.types.path;
-        default = "${cfg.package}/lib/node_modules/sillytavern/config.yaml";
-        defaultText = lib.literalExpression "\${cfg.package}/lib/node_modules/sillytavern/config.yaml";
+        default = "${cfg.package}/lib/node_modules/sillytavern/default/config.yaml";
+        defaultText = lib.literalExpression "\${cfg.package}/lib/node_modules/sillytavern/default/config.yaml";
         description = ''
           Path to the SillyTavern configuration file.
         '';
