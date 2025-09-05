From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] immersed: 10.6.0 -> 10.9.0
Date: Fri, 05 Sep 2025 16:02:52 +0000
Message-ID: <440460.patch.2ed2627a450f@nixpkgs.nixlore.dev>
In-Reply-To: <440460@nixpkgs.nixlore.dev>
References: <440460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440460/commits/2ed2627a450f64acc9b1585b9126441291cf19ab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Known bug: does not launch on COSMIC (other compositors unsure). Use XDG_SESSION_TYPE=x11 to fix.

(cherry picked from commit 60199cb5f2c5a26c79ae2b5acfe28ff7477c63d1)
---
 pkgs/by-name/im/immersed/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/im/immersed/package.nix b/pkgs/by-name/im/immersed/package.nix
index e39a0e16767f..491d6fae9d62 100644
--- a/pkgs/by-name/im/immersed/package.nix
+++ b/pkgs/by-name/im/immersed/package.nix
@@ -7,20 +7,20 @@
 }:
 let
   pname = "immersed";
-  version = "10.6.0";
+  version = "10.9.0";
 
   sources = lib.mapAttrs (_: fetchurl) (rec {
     x86_64-linux = {
-      url = "https://web.archive.org/web/20241229041449/https://static.immersed.com/dl/Immersed-x86_64.AppImage";
-      hash = "sha256-u07QpGXEXbp7ApZgerq36x+4Wxsz08YAruIVnZeS0ck=";
+      url = "https://web.archive.org/web/20250725134919if_/https://static.immersed.com/dl/Immersed-x86_64.AppImage";
+      hash = "sha256-plGcvZRpV+nhQ4FoYiIuLmyOg/SHJ8ZjT4Fh6UyH9W0=";
     };
     aarch64-linux = {
-      url = "https://web.archive.org/web/20241229041902/https://static.immersed.com/dl/Immersed-aarch64.AppImage";
+      url = "https://web.archive.org/web/20250725135029if_/https://static.immersed.com/dl/Immersed-aarch64.AppImage";
       hash = "sha256-3BokV30y6QRjE94K7JQ6iIuQw1t+h3BKZY+nEFGTVHI=";
     };
     x86_64-darwin = {
-      url = "https://web.archive.org/web/20241229041652/https://static.immersed.com/dl/Immersed.dmg";
-      hash = "sha256-Sgfm0giVR1dDIFIDpNmGmXLXLRgpMXrVxD/oyPc+Lq0=";
+      url = "https://web.archive.org/web/20250725135025if_/https://static.immersed.com/dl/Immersed.dmg";
+      hash = "sha256-lmSkatB75Bztm19aCC50qrd/NV+HQX9nBMOTxIguaqI=";
     };
     aarch64-darwin = x86_64-darwin;
   });
