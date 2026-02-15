From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openttd: remove redundant zlib.override
Date: Sun, 15 Feb 2026 08:41:50 +0000
Message-ID: <490601.patch.25f1c83fdeb4@nixpkgs.nixlore.dev>
In-Reply-To: <490601@nixpkgs.nixlore.dev>
References: <490601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490601/commits/25f1c83fdeb47d7a021a684700aa965a6831ac27
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
index 02d2d813973d..37b38d982678 100644
--- a/pkgs/by-name/op/openttd/package.nix
+++ b/pkgs/by-name/op/openttd/package.nix
@@ -8,7 +8,6 @@
   SDL2,
   libpng,
   zlib,
-  zlib' ? zlib.override { static = true; },
   xz,
   freetype,
   fontconfig,
@@ -89,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     libpng
     xz
-    zlib'
+    zlib
     freetype
     fontconfig
     curl
