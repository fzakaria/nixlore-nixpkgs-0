From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xray-rules-dat: 26.10.31 -> 26.11.9
Date: Mon, 16 Nov 2026 15:19:48 +0000
Message-ID: <589061.patch.f15b1f7a96a9@nixpkgs.nixlore.dev>
In-Reply-To: <589061@nixpkgs.nixlore.dev>
References: <589061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589061/commits/f15b1f7a96a9e0d77d9d46f9cbb20918d884756b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xray-rules-dat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xr/xray-rules-dat/package.nix b/pkgs/by-name/xr/xray-rules-dat/package.nix
index b2363934eff3..f001b4c7c2d1 100644
--- a/pkgs/by-name/xr/xray-rules-dat/package.nix
+++ b/pkgs/by-name/xr/xray-rules-dat/package.nix
@@ -7,7 +7,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "xray-rules-dat";
-  version = "26.10.31";
+  version = "26.11.9";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # We cannot use Xray-rules-dat releases directly because they are only kept for 7 days.
     # The architecture doesn't matter since we only use geoip.dat and geosite.dat, so the smallest bundle is chosen.
     url = "https://github.com/XTLS/Xray-core/releases/download/v${finalAttrs.version}/Xray-openbsd-arm64-v8a.zip";
-    hash = "sha256-3DI6jEb8+LlCK/+PQacX6CqhhfkNVBKH1xR9mY6u88g=";
+    hash = "sha256-4HJt0q0bDWJCvY790gHwp2QFDs9xKJLxzXoVEH2pvwA=";
     stripRoot = false;
   };
 
