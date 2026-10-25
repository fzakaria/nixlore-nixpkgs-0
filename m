From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libowfat: use mirror URL for source
Date: Sun, 25 Oct 2026 21:13:20 +0000
Message-ID: <578980.patch.031a35b80a51@nixpkgs.nixlore.dev>
In-Reply-To: <578980@nixpkgs.nixlore.dev>
References: <578980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578980/commits/031a35b80a51edae648cdc882f3529e97dda5cff
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libowfat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libowfat/package.nix b/pkgs/by-name/li/libowfat/package.nix
index 2e4dba88dd1e..811f25003bb2 100644
--- a/pkgs/by-name/li/libowfat/package.nix
+++ b/pkgs/by-name/li/libowfat/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.34";
 
   src = fetchurl {
-    url = "https://www.fefe.de/libowfat/libowfat-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-1DMNNzrJWBs5e8JKIq0ff11Yp/422dI5/jUs7/xdMEs=";
+    url = "https://deb.debian.org/debian/pool/main/libo/libowfat/libowfat_${finalAttrs.version}.orig.tar.xz";
+    hash = "sha256-1DMNNzrJWBs5e8JKIq0ff11Yp/422dI5/jUs7/xdMEs=";
   };
 
   # Fix for glibc 2.34 from Gentoo
