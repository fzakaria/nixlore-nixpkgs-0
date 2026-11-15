From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/35] lxqt.lximage-qt: 2.4.0 -> 2.5.0
Date: Sun, 15 Nov 2026 19:55:49 +0000
Message-ID: <588718.patch.e1fd9f445e78@nixpkgs.nixlore.dev>
In-Reply-To: <588718@nixpkgs.nixlore.dev>
References: <588718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588718/commits/e1fd9f445e7872c44f4101922ad2776eaea94beb
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lxqt/lximage-qt/compare/2.4.0...2.5.0

Also remove dependence on `menu-cache`, which is not needed anymore.
---
 pkgs/desktops/lxqt/lximage-qt/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/lxqt/lximage-qt/default.nix b/pkgs/desktops/lxqt/lximage-qt/default.nix
index af0bc01e980f..6fa19aa4c023 100644
--- a/pkgs/desktops/lxqt/lximage-qt/default.nix
+++ b/pkgs/desktops/lxqt/lximage-qt/default.nix
@@ -9,7 +9,6 @@
   libfm-qt,
   libpthread-stubs,
   lxqt-build-tools,
-  menu-cache,
   qtbase,
   qtimageformats,
   qtsvg,
@@ -21,13 +20,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lximage-qt";
-  version = "2.4.0";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "lxqt";
     repo = "lximage-qt";
     rev = version;
-    hash = "sha256-ThP7MuAKysJ/Q/JSO12CuwCt6mCU5tZ2DiKEO0Nfg3U=";
+    hash = "sha256-WAVJAysGjwTH12KXAGC732AdCkn+2QCmLey4hQbd98w=";
   };
 
   nativeBuildInputs = [
@@ -43,7 +42,6 @@ stdenv.mkDerivation rec {
     libexif
     libfm-qt
     libpthread-stubs
-    menu-cache
     qtbase
     qtimageformats # add-on module to support more image file formats
     qtsvg
