From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocketchat-desktop: use correct startup WM class in desktop file
Date: Wed, 14 Oct 2026 07:50:06 +0000
Message-ID: <573923.patch.14b84d8c1c90@nixpkgs.nixlore.dev>
In-Reply-To: <573923@nixpkgs.nixlore.dev>
References: <573923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573923/commits/14b84d8c1c9066da0924015e1099e19e3ea210eb
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://github.com/RocketChat/Rocket.Chat.Electron/issues/3390
---
 pkgs/by-name/ro/rocketchat-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rocketchat-desktop/package.nix b/pkgs/by-name/ro/rocketchat-desktop/package.nix
index b45c460129bf..811c1c56be59 100644
--- a/pkgs/by-name/ro/rocketchat-desktop/package.nix
+++ b/pkgs/by-name/ro/rocketchat-desktop/package.nix
@@ -127,7 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
       icon = "rocketchat-desktop";
       exec = "rocketchat-desktop";
       terminal = false;
-      startupWMClass = "Rocket.Chat";
+      startupWMClass = "rocket-chat";
       mimeTypes = [ "x-scheme-handler/rocketchat" ];
     })
   ];
