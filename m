From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] glibmm_2_68: 2.88.1 -> 2.89.1
Date: Thu, 03 Sep 2026 11:48:50 +0000
Message-ID: <559510.patch.e10d368551c1@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/e10d368551c15f6506c0238a63e46aa6735fcd41
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/glibmm/-/compare/2.88.1...2.89.1
---
 pkgs/by-name/gl/glibmm_2_68/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glibmm_2_68/package.nix b/pkgs/by-name/gl/glibmm_2_68/package.nix
index 9745652e0e76..6c4329edec69 100644
--- a/pkgs/by-name/gl/glibmm_2_68/package.nix
+++ b/pkgs/by-name/gl/glibmm_2_68/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "glibmm";
-  version = "2.88.1";
+  version = "2.89.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/glibmm/${lib.versions.majorMinor finalAttrs.version}/glibmm-${finalAttrs.version}.tar.xz";
-    hash = "sha256-wTn5YrFXXIgnzTnRrCG3o2e+O9oUCcDH4hopCQ83FQY=";
+    hash = "sha256-8ksymAeHMPuW7XBm+QC/R287rqiyg6KXXTvz9Oje9RM=";
   };
 
   nativeBuildInputs = [
