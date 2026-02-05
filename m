From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/31] various: rename references from libXfont2 to libxfont_2
Date: Thu, 05 Feb 2026 21:16:05 +0000
Message-ID: <487427.patch.0544441b2cc0@nixpkgs.nixlore.dev>
In-Reply-To: <487427@nixpkgs.nixlore.dev>
References: <487427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487427/commits/0544441b2cc0cd250c4872b81d412fbd68fc8b08
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xa/xarcan/package.nix   | 4 ++--
 pkgs/by-name/xw/xwayland/package.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xa/xarcan/package.nix b/pkgs/by-name/xa/xarcan/package.nix
index e854b7d1c5d8..953197d2a914 100644
--- a/pkgs/by-name/xa/xarcan/package.nix
+++ b/pkgs/by-name/xa/xarcan/package.nix
@@ -12,7 +12,7 @@
   libx11,
   libxau,
   libxdmcp,
-  libXfont2,
+  libxfont_2,
   libdrm,
   libgcrypt,
   libmd,
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalPackages: rec {
     libx11
     libxau
     libxdmcp
-    libXfont2
+    libxfont_2
     libdrm
     libgcrypt
     libmd
diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index d05978be289d..b28bffe4969f 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -17,7 +17,7 @@
   libxdmcp,
   libxext,
   libxfixes,
-  libXfont2,
+  libxfont_2,
   libXmu,
   libXpm,
   libXrender,
@@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
     libxdmcp
     libxext
     libxfixes
-    libXfont2
+    libxfont_2
     libXmu
     libXpm
     libXrender
