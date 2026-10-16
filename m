From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-rules-dat: 202610042206 -> 202610152206
Date: Fri, 16 Oct 2026 07:26:01 +0000
Message-ID: <574743.patch.46365a520be4@nixpkgs.nixlore.dev>
In-Reply-To: <574743@nixpkgs.nixlore.dev>
References: <574743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574743/commits/46365a520be425381ca7f5d36e2abc645be55b1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2ray-rules-dat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/v2/v2ray-rules-dat/package.nix b/pkgs/by-name/v2/v2ray-rules-dat/package.nix
index e9fe118668db..893279426a2d 100644
--- a/pkgs/by-name/v2/v2ray-rules-dat/package.nix
+++ b/pkgs/by-name/v2/v2ray-rules-dat/package.nix
@@ -5,7 +5,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "v2ray-rules-dat";
-  version = "202610042206";
+  version = "202610152206";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -25,11 +25,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   passthru = {
     geoipDat = fetchurl {
       url = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/${finalAttrs.version}/geoip.dat";
-      hash = "sha256-ORtSI2HFKATkhqmLU9l/PZwdPk5CF7s0lUd0oLRWuf0=";
+      hash = "sha256-GTHOwYParXCqhMH/dVnTFslM0+Z926S4/d3hJfEAaLw=";
     };
     geositeDat = fetchurl {
       url = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/${finalAttrs.version}/geosite.dat";
-      hash = "sha256-1OGXFHwQFxKakGp/FVBQzN4LKRzzdveHBxrz6AXMfSw=";
+      hash = "sha256-nZUdvy/Lq9BM0YBRpmeeqh2hJWbd9aphPlPq7oiufcc=";
     };
     updateScript = ./update.sh;
   };
