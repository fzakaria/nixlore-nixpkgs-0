From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] nixos/botamusique: remove hexa from maintainers
Date: Wed, 17 Dec 2025 14:48:32 +0000
Message-ID: <471686.patch.f7a357351e10@nixpkgs.nixlore.dev>
In-Reply-To: <471686@nixpkgs.nixlore.dev>
References: <471686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471686/commits/f7a357351e1088283c07c260c8c8056a70da8779
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/botamusique.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/audio/botamusique.nix b/nixos/modules/services/audio/botamusique.nix
index 0ee641dd0df0..1017d8d6fd0b 100644
--- a/nixos/modules/services/audio/botamusique.nix
+++ b/nixos/modules/services/audio/botamusique.nix
@@ -11,8 +11,6 @@ let
   configFile = format.generate "botamusique.ini" cfg.settings;
 in
 {
-  meta.maintainers = with lib.maintainers; [ hexa ];
-
   options.services.botamusique = {
     enable = lib.mkEnableOption "botamusique, a bot to play audio streams on mumble";
 
