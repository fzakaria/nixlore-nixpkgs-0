From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] treewide: rename all references to xorg.libFS to libfs
Date: Sat, 10 Jan 2026 21:52:15 +0000
Message-ID: <478832.patch.59a72bdb48fe@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/59a72bdb48fec5f6a46c7176a02df3c9d1227c81
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xa/xawtv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xa/xawtv/package.nix b/pkgs/by-name/xa/xawtv/package.nix
index 663b0bf31985..0b2e30d69757 100644
--- a/pkgs/by-name/xa/xawtv/package.nix
+++ b/pkgs/by-name/xa/xawtv/package.nix
@@ -11,7 +11,7 @@
   libXft,
   xorgproto,
   libv4l,
-  libFS,
+  libfs,
   libXaw,
   libXpm,
   libXext,
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     libXt
     libXft
     xorgproto
-    libFS
+    libfs
     perl
     alsa-lib
     aalib
