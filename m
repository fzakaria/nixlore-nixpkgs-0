From: "tobil4sk" <tobil4sk@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hashlink: change mbedtls_2 to mbedtls
Date: Sun, 22 Feb 2026 05:17:29 +0000
Message-ID: <492942.patch.f3ca1ba821bf@nixpkgs.nixlore.dev>
In-Reply-To: <492942@nixpkgs.nixlore.dev>
References: <492942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492942/commits/f3ca1ba821bf2c313da9e07a6115357e6a782088
X-GitHub-Login: tobil4sk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hashlink 1.15 compiles fine with mbedtls 3
---
 pkgs/by-name/ha/hashlink/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/hashlink/package.nix b/pkgs/by-name/ha/hashlink/package.nix
index 25bc2b734586..bb880c217bfd 100644
--- a/pkgs/by-name/ha/hashlink/package.nix
+++ b/pkgs/by-name/ha/hashlink/package.nix
@@ -10,7 +10,7 @@
   libjpeg_turbo,
   libuv,
   libvorbis,
-  mbedtls_2,
+  mbedtls,
   openal,
   pcre,
   SDL2,
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     libpng
     libuv
     libvorbis
-    mbedtls_2
+    mbedtls
     openal
     pcre
     SDL2
