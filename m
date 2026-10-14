From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocketchat-desktop: replace maintainers with myself
Date: Wed, 14 Oct 2026 15:47:51 +0000
Message-ID: <574043.patch.b1a3a7b79121@nixpkgs.nixlore.dev>
In-Reply-To: <574043@nixpkgs.nixlore.dev>
References: <574043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574043/commits/b1a3a7b7912160b54fdf48a35711c83eb01a3fdd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/573923#issuecomment-6164424324

(cherry picked from commit d7f455b528b2bd353f2134dc262c793da6f0fd6f)
---
 pkgs/by-name/ro/rocketchat-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rocketchat-desktop/package.nix b/pkgs/by-name/ro/rocketchat-desktop/package.nix
index 56b7640ad2e6..60010ea5d378 100644
--- a/pkgs/by-name/ro/rocketchat-desktop/package.nix
+++ b/pkgs/by-name/ro/rocketchat-desktop/package.nix
@@ -149,7 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/RocketChat/Rocket.Chat.Electron";
     changelog = "https://github.com/RocketChat/Rocket.Chat.Electron/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mynacol ];
+    maintainers = with lib.maintainers; [ chvp ];
     platforms = lib.platforms.linux;
   };
 })
