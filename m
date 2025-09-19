From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/music-assistant: librespot -> spotify
Date: Fri, 19 Sep 2025 06:38:02 +0000
Message-ID: <444238.patch.bcaa25786a38@nixpkgs.nixlore.dev>
In-Reply-To: <444238@nixpkgs.nixlore.dev>
References: <444238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444238/commits/bcaa25786a3898640b9318a816508b27693d8d59
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/music-assistant.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
index b7233878ecae..dadab7aa906f 100644
--- a/nixos/modules/services/audio/music-assistant.nix
+++ b/nixos/modules/services/audio/music-assistant.nix
@@ -84,7 +84,7 @@ in
         [
           lsof
         ]
-        ++ lib.optionals (lib.elem "librespot" cfg.providers) [
+        ++ lib.optionals (lib.elem "spotify" cfg.providers) [
           librespot
         ]
         ++ lib.optionals (lib.elem "snapcast" cfg.providers) [
