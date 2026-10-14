From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocketchat-desktop: use correct startup WM class in desktop file
Date: Wed, 14 Oct 2026 15:47:50 +0000
Message-ID: <574043.patch.0107daaa44b4@nixpkgs.nixlore.dev>
In-Reply-To: <574043@nixpkgs.nixlore.dev>
References: <574043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574043/commits/0107daaa44b431a4918f06fe24c07d58857ea347
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://github.com/RocketChat/Rocket.Chat.Electron/issues/3390

(cherry picked from commit 14b84d8c1c9066da0924015e1099e19e3ea210eb)
---
 pkgs/by-name/ro/rocketchat-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rocketchat-desktop/package.nix b/pkgs/by-name/ro/rocketchat-desktop/package.nix
index d76e20d83395..56b7640ad2e6 100644
--- a/pkgs/by-name/ro/rocketchat-desktop/package.nix
+++ b/pkgs/by-name/ro/rocketchat-desktop/package.nix
@@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
       icon = "rocketchat-desktop";
       exec = "rocketchat-desktop";
       terminal = false;
-      startupWMClass = "Rocket.Chat";
+      startupWMClass = "rocket-chat";
       mimeTypes = [ "x-scheme-handler/rocketchat" ];
     })
   ];
