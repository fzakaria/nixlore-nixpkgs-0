From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] libglycin: 2.2.1 -> 2.2.3
Date: Fri, 06 Nov 2026 18:25:11 +0000
Message-ID: <584116.patch.a420cf63fc92@nixpkgs.nixlore.dev>
In-Reply-To: <584116@nixpkgs.nixlore.dev>
References: <584116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584116/commits/a420cf63fc9227e716217e6e80a03acd4900ba42
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/glycin/-/compare/2.2.1...2.2.3
---
 pkgs/by-name/li/libglycin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
index 7e299f3361e7..e9e6554fd0f9 100644
--- a/pkgs/by-name/li/libglycin/package.nix
+++ b/pkgs/by-name/li/libglycin/package.nix
@@ -31,7 +31,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libglycin";
-  version = "2.2.1";
+  version = "2.2.3";
 
   outputs = [
     "out"
@@ -43,12 +43,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/glycin/${lib.versions.majorMinor finalAttrs.version}/glycin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-k3rlcddsDeXlnblE0RlJgTYL437peHVyl4G8OBbd6v4=";
+    hash = "sha256-p2d3ZEL84f6nvaAXi0xEPSQcM6xy4O+DxuBsrqqn2fo=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-juN2dr0zknZIXIQNgxsJHhnR2kn4bDtlyc6P6AwNKOU=";
+    hash = "sha256-S0jj5wtrtwmlZcGXQd6FZMBOTb1Lto5Tj4+lsavZUTg=";
   };
 
   nativeBuildInputs = [
