From: "dichgrem" <brcefy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] husi: fix libX11 -> libx11
Date: Thu, 09 Apr 2026 12:13:10 +0000
Message-ID: <508306.patch.79634b386361@nixpkgs.nixlore.dev>
In-Reply-To: <508306@nixpkgs.nixlore.dev>
References: <508306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508306/commits/79634b38636138f00e15eec990ad5c75d76634fe
X-GitHub-Login: Dichgrem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/husi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/husi/package.nix b/pkgs/by-name/hu/husi/package.nix
index 0802458b6f3d..656a7d1a1f11 100644
--- a/pkgs/by-name/hu/husi/package.nix
+++ b/pkgs/by-name/hu/husi/package.nix
@@ -6,7 +6,7 @@
   makeWrapper,
   openjdk21,
   libGL,
-  libX11,
+  libx11,
   fontconfig,
   freetype,
   libxext,
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libGL
-    libX11
+    libx11
     fontconfig
     freetype
     libxext
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix LD_LIBRARY_PATH : ${
         lib.makeLibraryPath [
           libGL
-          libX11
+          libx11
           fontconfig
           freetype
           libxext
