From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] lmms: use qt5 instead of libsForQt5.qt5
Date: Fri, 05 Jun 2026 02:05:40 +0000
Message-ID: <528188.patch.13a70fb17c34@nixpkgs.nixlore.dev>
In-Reply-To: <528188@nixpkgs.nixlore.dev>
References: <528188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528188/commits/13a70fb17c343d51bf29e83014be9d10d5ee4156
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmms/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/lm/lmms/package.nix b/pkgs/by-name/lm/lmms/package.nix
index ecc8e43fadf1..3d9150708c24 100644
--- a/pkgs/by-name/lm/lmms/package.nix
+++ b/pkgs/by-name/lm/lmms/package.nix
@@ -17,7 +17,6 @@
   libjack2,
   libogg,
   libpulseaudio,
-  libsForQt5,
   libsamplerate,
   libsoundio,
   libsndfile,
@@ -73,16 +72,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    libsForQt5.qt5.qttools
+    qt5.qttools
     pkg-config
     qt5.wrapQtAppsHook
   ];
 
   buildInputs = [
     fftwFloat
-    libsForQt5.qt5.qtbase
-    libsForQt5.qt5.qtsvg
-    libsForQt5.qt5.qtx11extras
+    qt5.qtbase
+    qt5.qtsvg
+    qt5.qtx11extras
     libsamplerate
     libsndfile
   ]
