From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fix: alphabetize order + add trailingg newline
Date: Fri, 17 Oct 2025 14:38:04 +0000
Message-ID: <452947.patch.b92c3365c9ab@nixpkgs.nixlore.dev>
In-Reply-To: <452947@nixpkgs.nixlore.dev>
References: <452947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452947/commits/b92c3365c9ab92e2d040269314649d830d653e49
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/love/11.nix | 50 +++++++++++------------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index ecb230122d24..5bffd914ed39 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -1,26 +1,26 @@
 {
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
   SDL2,
-  openal,
-  luajit,
-  lua5_1,
-  freetype,
-  physfs,
-  libmodplug,
-  mpg123,
-  libvorbis,
-  libogg,
-  libtheora,
   cmake,
+  fetchFromGitHub,
+  lib,
   libjpeg,
+  libmodplug,
+  libogg,
   libpng,
+  libtheora,
+  libvorbis,
   libwebp,
+  lua5_1,
+  luajit,
   mesa,
+  mpg123,
+  openal,
+  physfs,
+  pkg-config,
+  stdenv,
   xorg,
   zlib,
+  freetype,
 }:
 
 stdenv.mkDerivation rec {
@@ -41,20 +41,20 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    zlib
-    libpng
-    libjpeg
-    libwebp
-    freetype
-    physfs
-    openal
     SDL2
-    libvorbis
+    freetype
+    libjpeg
+    libmodplug
     libogg
+    libpng
     libtheora
-    libmodplug
-    mpg123
+    libvorbis
+    libwebp
     lua5_1
+    mpg123
+    openal
+    physfs
+    zlib
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     mesa
@@ -138,4 +138,4 @@ stdenv.mkDerivation rec {
       dannydannydanny
     ];
   };
-}
\ No newline at end of file
+}
