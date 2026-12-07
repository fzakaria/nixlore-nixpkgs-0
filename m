From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/38] pike: pin to nettle_3
Date: Mon, 07 Dec 2026 22:58:01 +0000
Message-ID: <598990.patch.348e96ccbfe8@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/348e96ccbfe88670590837a633e96b70943402f3
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207225801.U4VzWw3PMzSN4b55wHF8Gt6728tmPxoDBXIUiQnE9q8@z>

---
 pkgs/by-name/pi/pike/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pike/package.nix b/pkgs/by-name/pi/pike/package.nix
index 39326377a568..87faf4eed54c 100644
--- a/pkgs/by-name/pi/pike/package.nix
+++ b/pkgs/by-name/pi/pike/package.nix
@@ -11,7 +11,7 @@
   flex,
   gmp,
   pcre2,
-  nettle,
+  nettle_3,
   libjpeg,
   libpng,
   libtiff,
@@ -65,7 +65,7 @@ let
       zlib
       ncurses
       libxcrypt-legacy # for libcrypt.so.1
-      nettle # for libnettle and libhogweed
+      nettle_3 # for libnettle and libhogweed
       libnsl # for libnsl.so
     ];
 
@@ -142,7 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gmp
     pcre2
-    nettle
+    nettle_3
     libjpeg
     libpng
     libtiff
