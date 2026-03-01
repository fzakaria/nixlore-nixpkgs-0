From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libphidget22: 1.23.20250925 -> 1.25.20260408
Date: Sun, 01 Mar 2026 12:42:57 +0000
Message-ID: <495510.patch.69fbc6ecc5e5@nixpkgs.nixlore.dev>
In-Reply-To: <495510@nixpkgs.nixlore.dev>
References: <495510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495510/commits/69fbc6ecc5e5b654dca75e2508897dea75d25326
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libphidget22/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libphidget22/package.nix b/pkgs/by-name/li/libphidget22/package.nix
index bf15bd17871d..47160407a60a 100644
--- a/pkgs/by-name/li/libphidget22/package.nix
+++ b/pkgs/by-name/li/libphidget22/package.nix
@@ -7,7 +7,7 @@
 }:
 let
   # This package should be updated together with libphidget22extra
-  version = "1.23.20250925";
+  version = "1.25.20260408";
 in
 stdenv.mkDerivation {
   pname = "libphidget22";
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://www.phidgets.com/downloads/phidget22/libraries/linux/libphidget22/libphidget22-${version}.tar.gz";
-    hash = "sha256-/2OgjiuoK3+gJ95tSk809OfMABUtKPN9bb4pVH447Ik=";
+    hash = "sha256-5tPSePzHrDNFx0Xox01cfYBbw9e8d0IGrDGWu39qAG4=";
   };
 
   nativeBuildInputs = [ automake ];
