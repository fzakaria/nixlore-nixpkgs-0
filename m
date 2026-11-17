From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbeans: 31 -> 32
Date: Tue, 17 Nov 2026 00:44:49 +0000
Message-ID: <589260.patch.46aaef232b69@nixpkgs.nixlore.dev>
In-Reply-To: <589260@nixpkgs.nixlore.dev>
References: <589260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589260/commits/46aaef232b69c7ad4c5508911632712acbe40410
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbeans/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netbeans/package.nix b/pkgs/by-name/ne/netbeans/package.nix
index 00af3659058c..2335d03cd820 100644
--- a/pkgs/by-name/ne/netbeans/package.nix
+++ b/pkgs/by-name/ne/netbeans/package.nix
@@ -13,7 +13,7 @@
 }:
 
 let
-  version = "31";
+  version = "32";
   desktopItem = makeDesktopItem {
     name = "netbeans";
     exec = "netbeans";
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
   inherit version;
   src = fetchurl {
     url = "mirror://apache/netbeans/netbeans/${version}/netbeans-${version}-bin.zip";
-    hash = "sha256-HV8+tA9YjFot8ZVpvJ2Z/Q+AKO654Iv8jInGgsOhtfs=";
+    hash = "sha256-r9bRSO5aaPWNn/AGnLU3LPNGvhiP3IpOXOuyVlacN1w=";
   };
 
   buildCommand = ''
@@ -57,7 +57,7 @@ stdenv.mkDerivation {
     # Extract pngs from the Apple icon image and create
     # the missing ones from the 1024x1024 image.
     icns2png --extract $out/netbeans/nb/netbeans.icns
-    for size in 16 24 32 48 64 131 256 512 1024; do
+    for size in 16 24 32 48 64 132 256 512 1024; do
       mkdir -pv $out/share/icons/hicolor/"$size"x"$size"/apps
       if [ -e netbeans_"$size"x"$size"x32.png ]
       then
