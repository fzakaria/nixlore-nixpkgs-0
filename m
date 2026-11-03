From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwproton-bin: dwproton-11.0-15 -> dwproton-11.0-16
Date: Tue, 03 Nov 2026 12:03:29 +0000
Message-ID: <582659.patch.f450547e3128@nixpkgs.nixlore.dev>
In-Reply-To: <582659@nixpkgs.nixlore.dev>
References: <582659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582659/commits/f450547e3128f8dd4786871b1e5f797cedf2275b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwproton-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dw/dwproton-bin/package.nix b/pkgs/by-name/dw/dwproton-bin/package.nix
index 8bd498d919f9..f4d4b5f12260 100644
--- a/pkgs/by-name/dw/dwproton-bin/package.nix
+++ b/pkgs/by-name/dw/dwproton-bin/package.nix
@@ -13,7 +13,7 @@ proton-ge-bin.overrideAttrs (
     inherit (finalAttrs.passthru.variants.${stdenvNoCC.hostPlatform.system}) src toolName;
 
     pname = "dwproton-bin";
-    version = "dwproton-11.0-15";
+    version = "dwproton-11.0-16";
 
     passthru = {
       variants = {
@@ -21,7 +21,7 @@ proton-ge-bin.overrideAttrs (
           toolName = "${finalAttrs.version}-x86_64";
           src = fetchzip {
             url = "https://dawn.wine/dawn-winery/dwproton/releases/download/${finalAttrs.version}/${finalAttrs.version}-x86_64.tar.xz";
-            hash = "sha256-vF5O5sR1/zr1+06SraznN4u8eRtp47bVYxj0ntCZIwQ=";
+            hash = "sha256-fNAT/PRoWE5WcjGmoZYjPXx+wF0rlKuUXWQk0+P7s7U=";
           };
         };
       };
