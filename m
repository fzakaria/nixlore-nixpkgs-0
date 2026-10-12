From: "Vegard Bieker Matthey" <VegardMatthey@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: 9.15.0 -> 9.16.0
Date: Mon, 12 Oct 2026 00:18:34 +0000
Message-ID: <573023.patch.7da965b8a65c@nixpkgs.nixlore.dev>
In-Reply-To: <573023@nixpkgs.nixlore.dev>
References: <573023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573023/commits/7da965b8a65c38d0342920027e6aa4766f089880
X-GitHub-Login: Ar4m1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calibre/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 5589610f72dc..45f51f4641c6 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -11,6 +11,7 @@
   hyphen,
   icu,
   imagemagick,
+  libavif,
   libjpeg,
   libmtp,
   libpng,
@@ -41,14 +42,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "calibre";
-  version = "9.15.0";
+  version = "9.16.0";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://download.calibre-ebook.com/${finalAttrs.version}/calibre-${finalAttrs.version}.tar.xz";
-    hash = "sha256-nwLTbeyvRrF2ob73Q0kjJQi8wrSwbRZiu9H9QmxX1Vk=";
+    hash = "sha256-mUipq6Kk7h9FiqeRymMIUoAX+ScPspgP3wFjeWf3yeU=";
   };
 
   patches =
@@ -66,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
       (fetchpatch {
         name = "0007-Hardening-Qt-code-${debian-tag}.patch";
         url = "https://github.com/debian-calibre/calibre/raw/refs/tags/debian/${debian-tag}/debian/patches/hardening/0007-Hardening-Qt-code.patch";
-        hash = "sha256-ItJalYmBhK4Qgz6QDGbPpBMaa6oGQetQvg5ie3oxFMM=";
+        hash = "sha256-IMrk//WCn3rvriBuivnYrurRdLc7R7XBCpaWgHmMcHY=";
       })
     ];
 
@@ -113,6 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
     hyphen
     icu
     imagemagick
+    libavif
     libjpeg
     libmtp
     libpng
