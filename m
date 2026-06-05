From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] animeko: use qt5 instead of libsForQt5.qt5
Date: Fri, 05 Jun 2026 02:05:46 +0000
Message-ID: <528188.patch.498711475d50@nixpkgs.nixlore.dev>
In-Reply-To: <528188@nixpkgs.nixlore.dev>
References: <528188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528188/commits/498711475d508b7d0b5ee3941fa3309d5b8b8c32
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/animeko/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
index c449e47c09da..5dd297d61972 100644
--- a/pkgs/by-name/an/animeko/package.nix
+++ b/pkgs/by-name/an/animeko/package.nix
@@ -37,7 +37,7 @@
   libkate,
   librsvg,
   libxpm,
-  libsForQt5,
+  qt5,
   libupnp,
   aalib,
   libcaca,
@@ -175,9 +175,9 @@ stdenv.mkDerivation (finalAttrs: {
     libkate
     librsvg
     libxpm
-    libsForQt5.qt5.qtsvg
-    libsForQt5.qt5.qtbase
-    libsForQt5.qt5.qtx11extras
+    qt5.qtsvg
+    qt5.qtbase
+    qt5.qtx11extras
     libupnp
     aalib
     libcaca
