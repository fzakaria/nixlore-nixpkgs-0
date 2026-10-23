From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] fbv: libpng12 -> libpng
Date: Fri, 23 Oct 2026 15:32:31 +0000
Message-ID: <577920.patch.87c8c0bdf63a@nixpkgs.nixlore.dev>
In-Reply-To: <577920@nixpkgs.nixlore.dev>
References: <577920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577920/commits/87c8c0bdf63a5922e267f8dc5738c55111527e48
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- built on `x86_64-linux` and `aarch64-linux`
- tested on `x86_64-linux` in agetty, seems to work
---
 pkgs/by-name/fb/fbv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fb/fbv/package.nix b/pkgs/by-name/fb/fbv/package.nix
index d1e51bc32807..e54c0bba59f9 100644
--- a/pkgs/by-name/fb/fbv/package.nix
+++ b/pkgs/by-name/fb/fbv/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   getopt,
   libjpeg,
-  libpng12,
+  libpng,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     getopt
     libjpeg
-    libpng12
+    libpng
   ];
 
   enableParallelBuilding = true;
