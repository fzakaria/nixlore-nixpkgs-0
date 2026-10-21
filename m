From: "Aria" <149911531+ariaofdelusion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwproton-bin: dwproton-11.0-14 -> dwproton-11.0-15
Date: Wed, 21 Oct 2026 09:59:06 +0000
Message-ID: <576761.patch.3e371b101ffb@nixpkgs.nixlore.dev>
In-Reply-To: <576761@nixpkgs.nixlore.dev>
References: <576761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576761/commits/3e371b101ffb01e17ab4d66a6e2f37c5581fea0b
X-GitHub-Login: ariaofdelusion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwproton-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dw/dwproton-bin/package.nix b/pkgs/by-name/dw/dwproton-bin/package.nix
index 98cbc2b6c65f..8bd498d919f9 100644
--- a/pkgs/by-name/dw/dwproton-bin/package.nix
+++ b/pkgs/by-name/dw/dwproton-bin/package.nix
@@ -13,7 +13,7 @@ proton-ge-bin.overrideAttrs (
     inherit (finalAttrs.passthru.variants.${stdenvNoCC.hostPlatform.system}) src toolName;
 
     pname = "dwproton-bin";
-    version = "dwproton-11.0-14";
+    version = "dwproton-11.0-15";
 
     passthru = {
       variants = {
@@ -21,7 +21,7 @@ proton-ge-bin.overrideAttrs (
           toolName = "${finalAttrs.version}-x86_64";
           src = fetchzip {
             url = "https://dawn.wine/dawn-winery/dwproton/releases/download/${finalAttrs.version}/${finalAttrs.version}-x86_64.tar.xz";
-            hash = "sha256-dXtOdfqIU0wWQ0OXDRbHuFTifGJ7ti+Ij4g+a/RV71Q=";
+            hash = "sha256-vF5O5sR1/zr1+06SraznN4u8eRtp47bVYxj0ntCZIwQ=";
           };
         };
       };
