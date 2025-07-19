From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/mautrix-discord: remove unnecessary assertions
Date: Sat, 19 Jul 2025 17:57:59 +0000
Message-ID: <426721.patch.58757b9c450c@nixpkgs.nixlore.dev>
In-Reply-To: <426721@nixpkgs.nixlore.dev>
References: <426721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426721/commits/58757b9c450cba0c260c7996c899b095f8f2b0d9
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/mautrix-discord.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
index c08f2849c10c..1f0847a07a56 100644
--- a/nixos/modules/services/matrix/mautrix-discord.nix
+++ b/nixos/modules/services/matrix/mautrix-discord.nix
@@ -372,18 +372,6 @@ in
           The option `services.mautrix-discord.settings.bridge.permissions` has to be set.
         '';
       }
-      {
-        assertion = cfg.settings.appservice.id != "";
-        message = ''
-          The option `services.mautrix-discord.settings.appservice.id` has to be set.
-        '';
-      }
-      {
-        assertion = cfg.settings.appservice.bot.username != "";
-        message = ''
-          The option `services.mautrix-discord.settings.appservice.bot.username` has to be set.
-        '';
-      }
     ];
 
     users.users.mautrix-discord = {
