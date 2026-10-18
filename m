From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] libass: 0.17.4 -> 0.17.5
Date: Sun, 18 Oct 2026 05:20:55 +0000
Message-ID: <575490.patch.c44446896e55@nixpkgs.nixlore.dev>
In-Reply-To: <575490@nixpkgs.nixlore.dev>
References: <575490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575490/commits/c44446896e559f4ec97ac683dc01341ac8807454
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 09079d2c90500c01198c4f9e98fb46a5ed84f8bb)
---
 pkgs/by-name/li/libass/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libass/package.nix b/pkgs/by-name/li/libass/package.nix
index 045b0d926bdb..ac1199162deb 100644
--- a/pkgs/by-name/li/libass/package.nix
+++ b/pkgs/by-name/li/libass/package.nix
@@ -17,11 +17,11 @@ assert fontconfigSupport -> fontconfig != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libass";
-  version = "0.17.4";
+  version = "0.17.5";
 
   src = fetchurl {
     url = "https://github.com/libass/libass/releases/download/${finalAttrs.version}/libass-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ePEXm4ONAl6cJuj+8z+AkvZWEURP+hv8DPrGozURoFo=";
+    hash = "sha256-LcolwODIN93wC1IBGz+CysHk3dOtAYIngGsMIoiGSsw=";
   };
 
   outputs = [
