From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbeans: 30 -> 31
Date: Wed, 19 Aug 2026 19:20:50 +0000
Message-ID: <554423.patch.9e28c722837f@nixpkgs.nixlore.dev>
In-Reply-To: <554423@nixpkgs.nixlore.dev>
References: <554423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554423/commits/9e28c722837fe3f7a097dea071c95ad0a6cc2cec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbeans/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netbeans/package.nix b/pkgs/by-name/ne/netbeans/package.nix
index 60a06763f297..00af3659058c 100644
--- a/pkgs/by-name/ne/netbeans/package.nix
+++ b/pkgs/by-name/ne/netbeans/package.nix
@@ -13,7 +13,7 @@
 }:
 
 let
-  version = "30";
+  version = "31";
   desktopItem = makeDesktopItem {
     name = "netbeans";
     exec = "netbeans";
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
   inherit version;
   src = fetchurl {
     url = "mirror://apache/netbeans/netbeans/${version}/netbeans-${version}-bin.zip";
-    hash = "sha256-q5Ufx1vdLtU75+TkfiKBWu65I7HD5yS/BTbGXM1c1GY=";
+    hash = "sha256-HV8+tA9YjFot8ZVpvJ2Z/Q+AKO654Iv8jInGgsOhtfs=";
   };
 
   buildCommand = ''
@@ -57,7 +57,7 @@ stdenv.mkDerivation {
     # Extract pngs from the Apple icon image and create
     # the missing ones from the 1024x1024 image.
     icns2png --extract $out/netbeans/nb/netbeans.icns
-    for size in 16 24 32 48 64 130 256 512 1024; do
+    for size in 16 24 32 48 64 131 256 512 1024; do
       mkdir -pv $out/share/icons/hicolor/"$size"x"$size"/apps
       if [ -e netbeans_"$size"x"$size"x32.png ]
       then
