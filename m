From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-rules-dat: 202611202204 -> 202611302204
Date: Tue, 01 Dec 2026 15:44:08 +0000
Message-ID: <596153.patch.d60958bf1e77@nixpkgs.nixlore.dev>
In-Reply-To: <596153@nixpkgs.nixlore.dev>
References: <596153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596153/commits/d60958bf1e77cee03e6fec7d084b62d5b0c9330e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2ray-rules-dat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/v2/v2ray-rules-dat/package.nix b/pkgs/by-name/v2/v2ray-rules-dat/package.nix
index 7d9327691901..1db619594d5d 100644
--- a/pkgs/by-name/v2/v2ray-rules-dat/package.nix
+++ b/pkgs/by-name/v2/v2ray-rules-dat/package.nix
@@ -5,7 +5,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "v2ray-rules-dat";
-  version = "202611202204";
+  version = "202611302204";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -26,11 +26,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   passthru = {
     geoipDat = fetchurl {
       url = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/${finalAttrs.version}/geoip.dat";
-      hash = "sha256-1OxMXl1aOME5mWTqn9jJQohCajsxtIOQS2eBn8B/RGY=";
+      hash = "sha256-ncjn3o24MAzie2BvSjBjImVxPS8zvMVowNLETIJchoc=";
     };
     geositeDat = fetchurl {
       url = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/${finalAttrs.version}/geosite.dat";
-      hash = "sha256-8DINDPIkMerONFlGpfsZamZU4+JEQd/6PqOO8ozUQok=";
+      hash = "sha256-p+bo/xGawZzDZMsXCQg6n4IfVYKZL4Pu5XoBEnjWE2Q=";
     };
     updateScript = ./update.sh;
   };
