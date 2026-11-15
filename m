From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/35] lxqt.lxqt-archiver: 1.4.0 -> 1.5.0
Date: Sun, 15 Nov 2026 19:55:52 +0000
Message-ID: <588718.patch.618ded9c33a0@nixpkgs.nixlore.dev>
In-Reply-To: <588718@nixpkgs.nixlore.dev>
References: <588718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588718/commits/618ded9c33a0c31ff7d38cf4fa00ff558047578a
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lxqt/lxqt-archiver/compare/1.4.0...1.5.0

Also remove dependence on `menu-cache`, which is not needed anymore.
---
 pkgs/desktops/lxqt/lxqt-archiver/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/lxqt/lxqt-archiver/default.nix b/pkgs/desktops/lxqt/lxqt-archiver/default.nix
index 5a2d9947fbf8..828898483996 100644
--- a/pkgs/desktops/lxqt/lxqt-archiver/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-archiver/default.nix
@@ -8,7 +8,6 @@
   json-glib,
   libexif,
   libfm-qt,
-  menu-cache,
   qtbase,
   qttools,
   qtwayland,
@@ -18,13 +17,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lxqt-archiver";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "lxqt";
     repo = "lxqt-archiver";
     rev = version;
-    hash = "sha256-f8s29INIJeqmPr6BWqQxYWWkjbG1wy+bUYZSy2OECKg=";
+    hash = "sha256-Nvko9uwjI4+bM5d0iIzD5kWkqU+SFVfgnTNIadYsMqU=";
   };
 
   nativeBuildInputs = [
@@ -39,7 +38,6 @@ stdenv.mkDerivation rec {
     json-glib
     libexif
     libfm-qt
-    menu-cache
     qtbase
     qtwayland
   ];
