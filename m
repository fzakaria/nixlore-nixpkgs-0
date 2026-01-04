From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/warpgate: drop `settings.config_provider`
Date: Sun, 04 Jan 2026 12:13:18 +0000
Message-ID: <476835.patch.e7993aa126d5@nixpkgs.nixlore.dev>
In-Reply-To: <476835@nixpkgs.nixlore.dev>
References: <476835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476835/commits/e7993aa126d511650f8fb33d03ce9e331310a190
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it ceased to exist since 0.14.0
---
 nixos/modules/services/security/warpgate.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/nixos/modules/services/security/warpgate.nix b/nixos/modules/services/security/warpgate.nix
index 7d6f2ca2596c..936edd5d835a 100644
--- a/nixos/modules/services/security/warpgate.nix
+++ b/nixos/modules/services/security/warpgate.nix
@@ -305,17 +305,6 @@ in
                 type = nullOr str;
               };
             };
-            config_provider = mkOption {
-              description = ''
-                Source of truth of users.
-                DO NOT change this, Warpgate only implemented database provider.
-              '';
-              default = "database";
-              type = enum [
-                "file"
-                "database"
-              ];
-            };
           };
         };
         default = { };
