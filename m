From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vips: 8.17.3 -> 8.18.0
Date: Thu, 18 Dec 2025 21:16:28 +0000
Message-ID: <472179.patch.ba7dc1e3ef1e@nixpkgs.nixlore.dev>
In-Reply-To: <472179@nixpkgs.nixlore.dev>
References: <472179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472179/commits/ba7dc1e3ef1e48dfaa4c6074d82be947f8605042
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/libvips/libvips/compare/v8.17.3...v8.18.0

Changelog: https://github.com/libvips/libvips/blob/refs/tags/v8.18.0/ChangeLog
---
 pkgs/by-name/vi/vips/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index a2213c1e1679..e7270aa523f2 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -31,9 +31,11 @@
   libimagequant,
   libjpeg,
   libjxl,
+  libraw,
   librsvg,
   libpng,
   libtiff,
+  libultrahdr,
   libwebp,
   matio,
   openexr,
@@ -52,7 +54,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vips";
-  version = "8.17.3";
+  version = "8.18.0";
 
   outputs = [
     "bin"
@@ -66,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libvips";
     repo = "libvips";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yxjfkb2R3JPHbz0vCG4hkW9Davoc9MUPHL9Cqc+Ik0Y=";
+    hash = "sha256-gAFB1VkOc+OBE8IvtKo5A/v2xqb/4RwV1Q8yU12HYOA=";
     # Remove unicode file names which leads to different checksums on HFS+
     # vs. other filesystems because of unicode normalisation.
     postFetch = ''
@@ -108,9 +110,11 @@ stdenv.mkDerivation (finalAttrs: {
     libimagequant
     libjpeg
     libjxl
+    libraw
     librsvg
     libpng
     libtiff
+    libultrahdr
     libwebp
     matio
     openexr
