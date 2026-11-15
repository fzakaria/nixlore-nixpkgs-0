From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] cinnamon-screensaver: 6.6.1 -> 6.8.1
Date: Sun, 15 Nov 2026 05:49:11 +0000
Message-ID: <588480.patch.ec04baeebf54@nixpkgs.nixlore.dev>
In-Reply-To: <588480@nixpkgs.nixlore.dev>
References: <588480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588480/commits/ec04baeebf545746b3967c28db7c543757371f53
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/cinnamon-screensaver/compare/6.6.1...6.8.1
---
 pkgs/by-name/ci/cinnamon-screensaver/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-screensaver/package.nix b/pkgs/by-name/ci/cinnamon-screensaver/package.nix
index d2a6b5d5aad5..797c93c8b77e 100644
--- a/pkgs/by-name/ci/cinnamon-screensaver/package.nix
+++ b/pkgs/by-name/ci/cinnamon-screensaver/package.nix
@@ -10,12 +10,8 @@
   gettext,
   cinnamon-desktop,
   cinnamon,
-  intltool,
-  libxslt,
   gtk3,
-  libgnomekbd,
   caribou,
-  libtool,
   wrapGAppsHook3,
   gobject-introspection,
   python3,
@@ -31,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cinnamon-screensaver";
-  version = "6.6.1";
+  version = "6.8.1";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cinnamon-screensaver";
     tag = finalAttrs.version;
-    hash = "sha256-NK33cIrcTicLs59eJ550FghjuWS93yD642ObAS55Dtk=";
+    hash = "sha256-boeCos+btHcCwdXYIspChIVzWqS+QDNLVet2K0/BuKk=";
   };
 
   patches = [
@@ -50,10 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     wrapGAppsHook3
     gettext
-    intltool
     dbus # for meson.build
-    libxslt
-    libtool
     meson
     ninja
     gobject-introspection
@@ -82,7 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
     cairo
     cinnamon-desktop
     cinnamon
-    libgnomekbd
     caribou
   ];
 
