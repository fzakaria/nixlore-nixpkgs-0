From: "Pascal Wittmann" <pascal.wittmann@red6-es.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiscamera: migrate to pcre2
Date: Wed, 17 Jun 2026 09:29:06 +0000
Message-ID: <532594.patch.243cc645a24a@nixpkgs.nixlore.dev>
In-Reply-To: <532594@nixpkgs.nixlore.dev>
References: <532594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532594/commits/243cc645a24a44eda51a0f435fdf98c963f666f4
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of #356387
---
 pkgs/by-name/ti/tiscamera/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tiscamera/package.nix b/pkgs/by-name/ti/tiscamera/package.nix
index f2a3bddd28ef..6edeaa1f4fa5 100644
--- a/pkgs/by-name/ti/tiscamera/package.nix
+++ b/pkgs/by-name/ti/tiscamera/package.nix
@@ -14,7 +14,7 @@
   libuuid,
   libzip,
   orc,
-  pcre,
+  pcre2,
   zstd,
   glib,
   gobject-introspection,
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     libuuid
     libzip
     orc
-    pcre
+    pcre2
     zstd
     glib
     gst_all_1.gstreamer
