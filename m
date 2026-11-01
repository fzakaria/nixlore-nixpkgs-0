From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam-rom-manager: 2.5.44 -> 2.6.0
Date: Sun, 01 Nov 2026 03:04:53 +0000
Message-ID: <581629.patch.7394bde1fd5e@nixpkgs.nixlore.dev>
In-Reply-To: <581629@nixpkgs.nixlore.dev>
References: <581629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581629/commits/7394bde1fd5e16890337ff8b0161412aba9bcfa4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam-rom-manager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/steam-rom-manager/package.nix b/pkgs/by-name/st/steam-rom-manager/package.nix
index 5e0f80986d4d..5c94a4a671f7 100644
--- a/pkgs/by-name/st/steam-rom-manager/package.nix
+++ b/pkgs/by-name/st/steam-rom-manager/package.nix
@@ -6,11 +6,11 @@
 
 appimageTools.wrapType2 rec {
   pname = "steam-rom-manager";
-  version = "2.5.44";
+  version = "2.6.0";
 
   src = fetchurl {
     url = "https://github.com/SteamGridDB/steam-rom-manager/releases/download/v${version}/Steam-ROM-Manager-${version}.AppImage";
-    sha256 = "sha256-/Lc23aKts1qu2Sgs5xoEX7Nx9O0i53xY8woQoyItZME=";
+    sha256 = "sha256-prxLLeABleGO7O/gEZKnxS/n2YkJJKwr905CXVzsTzU=";
   };
 
   extraInstallCommands =
