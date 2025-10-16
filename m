From: "Galen Huntington" <galen.huntington@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xv: fix build, add xrandr support
Date: Thu, 16 Oct 2025 23:05:48 +0000
Message-ID: <452756.patch.716201e481a4@nixpkgs.nixlore.dev>
In-Reply-To: <452756@nixpkgs.nixlore.dev>
References: <452756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452756/commits/716201e481a49089d5ab0906e735ec3ed26b8719
X-GitHub-Login: galenhuntington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xv/xv/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xv/xv/package.nix b/pkgs/by-name/xv/xv/package.nix
index 999634c8a9b1..a88e1e764391 100644
--- a/pkgs/by-name/xv/xv/package.nix
+++ b/pkgs/by-name/xv/xv/package.nix
@@ -7,7 +7,9 @@
   libpng,
   libwebp,
   libtiff,
+  libjpeg,
   jasper,
+  libxrandr,
 }:
 
 stdenv.mkDerivation rec {
@@ -28,7 +30,9 @@ stdenv.mkDerivation rec {
     libpng
     libwebp
     libtiff
+    libjpeg
     jasper
+    libxrandr
   ];
 
   meta = {
