From: "Vegard Bieker Matthey" <VegardMatthey@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: 9.16.0 -> 9.17.0
Date: Sat, 24 Oct 2026 02:33:12 +0000
Message-ID: <578139.patch.2372046e9047@nixpkgs.nixlore.dev>
In-Reply-To: <578139@nixpkgs.nixlore.dev>
References: <578139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578139/commits/2372046e90474f4e8ab250fe10785529f9bcd09f
X-GitHub-Login: Ar4m1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calibre/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 45f51f4641c6..e112ef0e36a9 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -12,6 +12,7 @@
   icu,
   imagemagick,
   libavif,
+  libjxl,
   libjpeg,
   libmtp,
   libpng,
@@ -42,14 +43,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "calibre";
-  version = "9.16.0";
+  version = "9.17.0";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://download.calibre-ebook.com/${finalAttrs.version}/calibre-${finalAttrs.version}.tar.xz";
-    hash = "sha256-mUipq6Kk7h9FiqeRymMIUoAX+ScPspgP3wFjeWf3yeU=";
+    hash = "sha256-B1B+qKzl+KD3aME6/beZrWhaY2wc29ixEWLdtBl0O+U=";
   };
 
   patches =
@@ -116,6 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
     imagemagick
     libavif
     libjpeg
+    libjxl
     libmtp
     libpng
     libstemmer
