From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/35] lxqt.pcmanfm-qt: 2.4.1 -> 2.5.0
Date: Sun, 15 Nov 2026 19:56:08 +0000
Message-ID: <588718.patch.47e9803c1a5d@nixpkgs.nixlore.dev>
In-Reply-To: <588718@nixpkgs.nixlore.dev>
References: <588718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588718/commits/47e9803c1a5dd8969b1040097697f6b2ceab77a0
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lxqt/pcmanfm-qt/compare/2.4.1...2.5.0

Also remove dependence on `menu-cache`, which is not needed anymore.
---
 pkgs/desktops/lxqt/pcmanfm-qt/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/lxqt/pcmanfm-qt/default.nix b/pkgs/desktops/lxqt/pcmanfm-qt/default.nix
index 7505d51fe52f..17705743e834 100644
--- a/pkgs/desktops/lxqt/pcmanfm-qt/default.nix
+++ b/pkgs/desktops/lxqt/pcmanfm-qt/default.nix
@@ -8,7 +8,6 @@
   libfm-qt,
   lxqt-build-tools,
   lxqt-menu-data,
-  menu-cache,
   pkg-config,
   qtbase,
   qtimageformats,
@@ -21,13 +20,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pcmanfm-qt";
-  version = "2.4.1";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "lxqt";
     repo = "pcmanfm-qt";
     rev = version;
-    hash = "sha256-c3DLzaTcdfWWnsjrYV552zNAHIfE/oF3mmQ73kjQXA0=";
+    hash = "sha256-PhSvyo0Alz7W6SikUOY+E9myDbJBe/wSwDVgH8b8xlA=";
   };
 
   nativeBuildInputs = [
@@ -43,7 +42,6 @@ stdenv.mkDerivation rec {
     libexif
     libfm-qt
     lxqt-menu-data
-    menu-cache
     qtbase
     qtimageformats # add-on module to support more image file formats
     qtwayland
