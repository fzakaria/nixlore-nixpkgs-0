From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] dconf: 0.49.0 -> 51.rc
Date: Thu, 03 Sep 2026 11:48:39 +0000
Message-ID: <559510.patch.82a42309247c@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/82a42309247c9e5ba7e6aab7c3683d7e06acf805
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/dconf/-/compare/0.49.0...51.rc
---
 pkgs/by-name/dc/dconf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dc/dconf/package.nix b/pkgs/by-name/dc/dconf/package.nix
index 1396fe83303a..25a9c8b34f55 100644
--- a/pkgs/by-name/dc/dconf/package.nix
+++ b/pkgs/by-name/dc/dconf/package.nix
@@ -27,7 +27,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dconf";
-  version = "0.49.0";
+  version = "51.rc";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -41,8 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withDocs "devdoc";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/dconf/${lib.versions.majorMinor finalAttrs.version}/dconf-${finalAttrs.version}.tar.xz";
-    sha256 = "FqR+SaWBVtu5ZXjhcIMlKZ5MGe6pvhKNW9Ev0JY9bDY=";
+    url = "mirror://gnome/sources/dconf/${lib.versions.major finalAttrs.version}/dconf-${finalAttrs.version}.tar.xz";
+    sha256 = "cddc5z4ZM13XidMLIv5l4sbD+9j/aC1JYmcRgcBEwtA=";
   };
 
   nativeBuildInputs = [
