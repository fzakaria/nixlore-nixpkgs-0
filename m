From: "alden" <84120+alden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fooyin: reorder buildInputs
Date: Thu, 22 Oct 2026 00:40:46 +0000
Message-ID: <577141.patch.b7e596c3df8f@nixpkgs.nixlore.dev>
In-Reply-To: <577141@nixpkgs.nixlore.dev>
References: <577141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577141/commits/b7e596c3df8fba60213a73c3bbc67f615821dd90
X-GitHub-Login: alden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fooyin/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
index f89d5b71a8a5..1a7719091c81 100644
--- a/pkgs/by-name/fo/fooyin/package.nix
+++ b/pkgs/by-name/fo/fooyin/package.nix
@@ -42,6 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [
+    # list from fooyin's BUILD.md
     kdePackages.qcoro
     kdePackages.qtbase
     kdePackages.qtsvg
@@ -51,22 +52,22 @@ stdenv.mkDerivation (finalAttrs: {
     icu
     kdsingleapplication
     zlib
+    libarchive
     # output plugins
     alsa-lib
     pipewire
+    libpulseaudio
     SDL2
     # input plugins
-    libebur128
     libsndfile
-    libarchive
     libopenmpt
     game-music-emu
+    libebur128
+    libcdio
+    libcdio-paranoia
     soundtouch
     soxr
-    libpulseaudio
     libprojectm
-    libcdio
-    libcdio-paranoia
   ];
 
   nativeBuildInputs = [
