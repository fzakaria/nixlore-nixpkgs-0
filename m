From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_021/100]_gnome-calendar:_49.1_=E2=86=92_50.0?=
Date: Thu, 19 Mar 2026 11:26:05 +0000
Message-ID: <501286.patch.af5f92db7f25@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286/commits/af5f92db7f250485f4a4989bddc30a136d6a2c5d
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-calendar/-/compare/49.1...50.0
---
 pkgs/by-name/gn/gnome-calendar/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-calendar/package.nix b/pkgs/by-name/gn/gnome-calendar/package.nix
index c3f2f04b7c1a..9f76e9a89df2 100644
--- a/pkgs/by-name/gn/gnome-calendar/package.nix
+++ b/pkgs/by-name/gn/gnome-calendar/package.nix
@@ -12,6 +12,7 @@
   gettext,
   libxml2,
   gnome,
+  fribidi,
   gtk4,
   evolution-data-server-gtk4,
   libical,
@@ -24,11 +25,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-calendar";
-  version = "49.1";
+  version = "50.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-calendar/${lib.versions.major finalAttrs.version}/gnome-calendar-${finalAttrs.version}.tar.xz";
-    hash = "sha256-DBEVqylNUyxMGfVs4Neu5T+OoysUMCCd0dntpHqD0sI=";
+    hash = "sha256-S3XfBxpS2Y+zXmR9AYAwEp0k2QB3kNAkV3RsmGF66rA=";
   };
 
   nativeBuildInputs = [
@@ -42,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    fribidi
     gtk4
     evolution-data-server-gtk4
     libical
