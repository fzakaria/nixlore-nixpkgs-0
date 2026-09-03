From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] gvfs: 1.60.3 -> 1.61.91
Date: Thu, 03 Sep 2026 11:49:17 +0000
Message-ID: <559510.patch.9eb83e126693@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/9eb83e126693621ed87e291b8cce6d9699e4fbce
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gvfs/-/compare/1.60.3...1.61.91
---
 pkgs/by-name/gv/gvfs/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gv/gvfs/package.nix b/pkgs/by-name/gv/gvfs/package.nix
index b681e59170e0..7bd89159e70e 100644
--- a/pkgs/by-name/gv/gvfs/package.nix
+++ b/pkgs/by-name/gv/gvfs/package.nix
@@ -17,7 +17,6 @@
   polkit,
   libgphoto2,
   avahi,
-  libarchive,
   fuse3,
   libcdio,
   libxml2,
@@ -46,11 +45,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gvfs";
-  version = "1.60.3";
+  version = "1.61.91";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gvfs/${lib.versions.majorMinor finalAttrs.version}/gvfs-${finalAttrs.version}.tar.xz";
-    hash = "sha256-TLIdURwuKVEamfOhk96qkUqLt9njciKGc8awha/2P0s=";
+    hash = "sha256-S1VhWzUfZBg+Y2gAzUXaDA2Slf6DnHOwl6GXLXqHGOI=";
   };
 
   patches = [
@@ -81,7 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     libgphoto2
     avahi
-    libarchive
     libimobiledevice
     libbluray
     libnfs
