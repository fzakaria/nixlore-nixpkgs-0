From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwproton-bin: dwproton-11.0-12 -> dwproton-11.0-13
Date: Tue, 29 Sep 2026 15:44:38 +0000
Message-ID: <568303.patch.184075f592cf@nixpkgs.nixlore.dev>
In-Reply-To: <568303@nixpkgs.nixlore.dev>
References: <568303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568303/commits/184075f592cfde2deb410caec12230ec1528a3de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwproton-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dw/dwproton-bin/package.nix b/pkgs/by-name/dw/dwproton-bin/package.nix
index 2f0095c97cf3..c412f70767c8 100644
--- a/pkgs/by-name/dw/dwproton-bin/package.nix
+++ b/pkgs/by-name/dw/dwproton-bin/package.nix
@@ -13,7 +13,7 @@ proton-ge-bin.overrideAttrs (
     inherit (finalAttrs.passthru.variants.${stdenvNoCC.hostPlatform.system}) src toolName;
 
     pname = "dwproton-bin";
-    version = "dwproton-11.0-12";
+    version = "dwproton-11.0-13";
 
     passthru = {
       variants = {
@@ -21,7 +21,7 @@ proton-ge-bin.overrideAttrs (
           toolName = "${finalAttrs.version}-x86_64";
           src = fetchzip {
             url = "https://dawn.wine/dawn-winery/dwproton/releases/download/${finalAttrs.version}/${finalAttrs.version}-x86_64.tar.xz";
-            hash = "sha256-NGyrXQcA+k87SnowFd41uq49luI32fZENTwFTma7NpI=";
+            hash = "sha256-INbvpKk01gMyt72Z2jlJvov5k4LZztpFuiYgVkGBc1I=";
           };
         };
       };
