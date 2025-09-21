From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] 0ad: update fmt
Date: Sun, 21 Sep 2025 09:36:47 +0000
Message-ID: <444918.patch.fcf731030799@nixpkgs.nixlore.dev>
In-Reply-To: <444918@nixpkgs.nixlore.dev>
References: <444918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444918/commits/fcf7310307995706f7f4bf033f5af5f6f08bd3e5
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeroad-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zeroad-unwrapped/package.nix b/pkgs/by-name/ze/zeroad-unwrapped/package.nix
index 5ea883a02ff2..e3afcd607c56 100644
--- a/pkgs/by-name/ze/zeroad-unwrapped/package.nix
+++ b/pkgs/by-name/ze/zeroad-unwrapped/package.nix
@@ -5,7 +5,7 @@
   fetchurl,
   fetchpatch,
   python3,
-  fmt_9,
+  fmt,
   libidn,
   pkg-config,
   spidermonkey_128,
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     gloox
     nvidia-texture-tools
     libsodium
-    fmt_9
+    fmt
     freetype
     premake5
     cxxtest
@@ -109,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
       "-I${libx11.dev}/include"
       "-I${libxcursor.dev}/include"
       "-I${SDL2}/include/SDL2"
-      "-I${fmt_9.dev}/include"
+      "-I${fmt.dev}/include"
       "-I${nvidia-texture-tools.dev}/include"
     ];
 
