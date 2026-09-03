From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] glibmm_2_68: 2.89.1 -> 2.90.0
Date: Thu, 03 Sep 2026 11:49:57 +0000
Message-ID: <559510.patch.effda61115e9@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/effda61115e99e802709107973e6fce70412a995
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/glibmm/-/compare/2.89.1...2.90.0
---
 pkgs/by-name/gl/glibmm_2_68/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glibmm_2_68/package.nix b/pkgs/by-name/gl/glibmm_2_68/package.nix
index 6c4329edec69..1b6cb629cdec 100644
--- a/pkgs/by-name/gl/glibmm_2_68/package.nix
+++ b/pkgs/by-name/gl/glibmm_2_68/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "glibmm";
-  version = "2.89.1";
+  version = "2.90.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/glibmm/${lib.versions.majorMinor finalAttrs.version}/glibmm-${finalAttrs.version}.tar.xz";
-    hash = "sha256-8ksymAeHMPuW7XBm+QC/R287rqiyg6KXXTvz9Oje9RM=";
+    hash = "sha256-4u+kVkPxa5/qLWKZ8vQD1nLq6s3fD/f4CU4a+bD1mAs=";
   };
 
   nativeBuildInputs = [
