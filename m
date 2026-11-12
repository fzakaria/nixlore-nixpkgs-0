From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam-rom-manager: 2.6.0 -> 2.6.3
Date: Thu, 12 Nov 2026 10:27:05 +0000
Message-ID: <587114.patch.39a9a9c55bfd@nixpkgs.nixlore.dev>
In-Reply-To: <587114@nixpkgs.nixlore.dev>
References: <587114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587114/commits/39a9a9c55bfd6e42c7908b29ad050e55bdadb533
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam-rom-manager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/steam-rom-manager/package.nix b/pkgs/by-name/st/steam-rom-manager/package.nix
index 5c94a4a671f7..60960d43c044 100644
--- a/pkgs/by-name/st/steam-rom-manager/package.nix
+++ b/pkgs/by-name/st/steam-rom-manager/package.nix
@@ -6,11 +6,11 @@
 
 appimageTools.wrapType2 rec {
   pname = "steam-rom-manager";
-  version = "2.6.0";
+  version = "2.6.3";
 
   src = fetchurl {
     url = "https://github.com/SteamGridDB/steam-rom-manager/releases/download/v${version}/Steam-ROM-Manager-${version}.AppImage";
-    sha256 = "sha256-prxLLeABleGO7O/gEZKnxS/n2YkJJKwr905CXVzsTzU=";
+    sha256 = "sha256-MUuP5q+0rX3NBsZrZVDCdx33/OdFk7+vSM5rGCnGegg=";
   };
 
   extraInstallCommands =
