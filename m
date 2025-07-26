From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/minecraft-server: revert typo
Date: Sat, 26 Jul 2025 01:15:31 +0000
Message-ID: <428487.patch.1a8725be7165@nixpkgs.nixlore.dev>
In-Reply-To: <428487@nixpkgs.nixlore.dev>
References: <428487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428487/commits/1a8725be716509110ab56ca028acda6d0233e541
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partially reverts e03123d50835c287a761ee8c47dbbc0fdc2ecc49
---
 nixos/modules/services/games/minecraft-server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
index a4d82a6779bf..a09380d280ef 100644
--- a/nixos/modules/services/games/minecraft-server.nix
+++ b/nixos/modules/services/games/minecraft-server.nix
@@ -165,7 +165,7 @@ in
           }
         '';
         description = ''
-          Minecraft server properties forthe server.properties file. Only has
+          Minecraft server properties for the server.properties file. Only has
           an effect when {option}`services.minecraft-server.declarative`
           is set to `true`. See
           <https://minecraft.wiki/w/Server.properties#Java_Edition>
