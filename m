From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] dconf: 51.rc -> 51.0
Date: Thu, 03 Sep 2026 11:49:48 +0000
Message-ID: <559510.patch.c2530b9573e5@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/c2530b9573e571594d1a8bebcc66c09bbbc1dd77
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/dconf/-/compare/51.rc...51.0
---
 pkgs/by-name/dc/dconf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dc/dconf/package.nix b/pkgs/by-name/dc/dconf/package.nix
index 25a9c8b34f55..177a67a365ae 100644
--- a/pkgs/by-name/dc/dconf/package.nix
+++ b/pkgs/by-name/dc/dconf/package.nix
@@ -27,7 +27,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dconf";
-  version = "51.rc";
+  version = "51.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/dconf/${lib.versions.major finalAttrs.version}/dconf-${finalAttrs.version}.tar.xz";
-    sha256 = "cddc5z4ZM13XidMLIv5l4sbD+9j/aC1JYmcRgcBEwtA=";
+    sha256 = "5lwbeGf4Nvqtn57gSs9cWmyuK7x4SDP+CTIH4MtZAkg=";
   };
 
   nativeBuildInputs = [
