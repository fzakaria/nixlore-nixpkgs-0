From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocketchat-desktop: replace maintainers with myself
Date: Wed, 14 Oct 2026 07:50:07 +0000
Message-ID: <573923.patch.d7f455b528b2@nixpkgs.nixlore.dev>
In-Reply-To: <573923@nixpkgs.nixlore.dev>
References: <573923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573923/commits/d7f455b528b2bd353f2134dc262c793da6f0fd6f
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/573923#issuecomment-6164424324
---
 pkgs/by-name/ro/rocketchat-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rocketchat-desktop/package.nix b/pkgs/by-name/ro/rocketchat-desktop/package.nix
index 811c1c56be59..3bf773320ee7 100644
--- a/pkgs/by-name/ro/rocketchat-desktop/package.nix
+++ b/pkgs/by-name/ro/rocketchat-desktop/package.nix
@@ -160,7 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/RocketChat/Rocket.Chat.Electron";
     changelog = "https://github.com/RocketChat/Rocket.Chat.Electron/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mynacol ];
+    maintainers = with lib.maintainers; [ chvp ];
     platforms = lib.platforms.linux;
   };
 })
