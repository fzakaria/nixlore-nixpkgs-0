From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] tiscamera: remove unused pcre dependency
Date: Thu, 23 Jul 2026 15:44:31 +0000
Message-ID: <544903.patch.571b1a74fe23@nixpkgs.nixlore.dev>
In-Reply-To: <544903@nixpkgs.nixlore.dev>
References: <544903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544903/commits/571b1a74fe2327eca32d03fad0826e10d1a648c7
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of #356387
closes #532594

Validated using diffoscope, package output is identical with and without pcre other than store path.
No mention of pcre in upstream sources.
---
 pkgs/by-name/ti/tiscamera/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ti/tiscamera/package.nix b/pkgs/by-name/ti/tiscamera/package.nix
index 2bf53fb1cc01..c7e43f0dc201 100644
--- a/pkgs/by-name/ti/tiscamera/package.nix
+++ b/pkgs/by-name/ti/tiscamera/package.nix
@@ -14,7 +14,6 @@
   libuuid,
   libzip,
   orc,
-  pcre,
   zstd,
   glib,
   gobject-introspection,
@@ -78,7 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
     libuuid
     libzip
     orc
-    pcre
     zstd
     glib
     gst_all_1.gstreamer
