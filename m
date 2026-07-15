From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] endless-sky: add missing `libxext` & `libsm` deps
Date: Wed, 15 Jul 2026 22:34:34 +0000
Message-ID: <542389.patch.c470a974e723@nixpkgs.nixlore.dev>
In-Reply-To: <542389@nixpkgs.nixlore.dev>
References: <542389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542389/commits/c470a974e723b54de8c4cc87fa4301a3ffbf6554
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/endless-sky/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/en/endless-sky/package.nix b/pkgs/by-name/en/endless-sky/package.nix
index 038294f7d0a4..621bd36211b1 100644
--- a/pkgs/by-name/en/endless-sky/package.nix
+++ b/pkgs/by-name/en/endless-sky/package.nix
@@ -7,7 +7,9 @@
   libpng,
   libjpeg,
   libogg,
+  libsm,
   libx11,
+  libxext,
   flac,
   glew,
   openal,
@@ -78,6 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     libjpeg
     libogg
+    libsm
+    libxext
     flac
     openal
     libmad
