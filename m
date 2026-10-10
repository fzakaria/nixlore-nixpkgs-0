From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwproton-bin: dwproton-11.0-13 -> dwproton-11.0-14
Date: Sat, 10 Oct 2026 18:03:05 +0000
Message-ID: <572562.patch.6b0557519cc1@nixpkgs.nixlore.dev>
In-Reply-To: <572562@nixpkgs.nixlore.dev>
References: <572562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572562/commits/6b0557519cc14997c60bfd175ef12d0705ebf508
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwproton-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dw/dwproton-bin/package.nix b/pkgs/by-name/dw/dwproton-bin/package.nix
index c412f70767c8..98cbc2b6c65f 100644
--- a/pkgs/by-name/dw/dwproton-bin/package.nix
+++ b/pkgs/by-name/dw/dwproton-bin/package.nix
@@ -13,7 +13,7 @@ proton-ge-bin.overrideAttrs (
     inherit (finalAttrs.passthru.variants.${stdenvNoCC.hostPlatform.system}) src toolName;
 
     pname = "dwproton-bin";
-    version = "dwproton-11.0-13";
+    version = "dwproton-11.0-14";
 
     passthru = {
       variants = {
@@ -21,7 +21,7 @@ proton-ge-bin.overrideAttrs (
           toolName = "${finalAttrs.version}-x86_64";
           src = fetchzip {
             url = "https://dawn.wine/dawn-winery/dwproton/releases/download/${finalAttrs.version}/${finalAttrs.version}-x86_64.tar.xz";
-            hash = "sha256-INbvpKk01gMyt72Z2jlJvov5k4LZztpFuiYgVkGBc1I=";
+            hash = "sha256-dXtOdfqIU0wWQ0OXDRbHuFTifGJ7ti+Ij4g+a/RV71Q=";
           };
         };
       };
