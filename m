From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ario: remove unused libsoup_2_4 dependency
Date: Sun, 31 May 2026 03:54:53 +0000
Message-ID: <526209.patch.1a06533d3492@nixpkgs.nixlore.dev>
In-Reply-To: <526209@nixpkgs.nixlore.dev>
References: <526209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526209/commits/1a06533d34925edc8c063f75895dc4b04ae1eb96
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to no longer be used upstream. I'm having a hard time
pinpointing exactly when this occurred via SourceForge, but the source
archive from `ario.src` doesn't mention libsoup at all, the package
builds and runs, and Debian seems to have removed the dependency at some
point as well.
---
 pkgs/by-name/ar/ario/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ar/ario/package.nix b/pkgs/by-name/ar/ario/package.nix
index d08fca8aed30..c2107b3bb5d9 100644
--- a/pkgs/by-name/ar/ario/package.nix
+++ b/pkgs/by-name/ar/ario/package.nix
@@ -11,7 +11,6 @@
   gettext,
   gtk3,
   libmpdclient,
-  libsoup_2_4,
   libxml2,
   taglib,
   wrapGAppsHook3,
@@ -40,7 +39,6 @@ stdenv.mkDerivation rec {
     dbus-glib
     gtk3
     libmpdclient
-    libsoup_2_4
     libxml2
     taglib
   ];
