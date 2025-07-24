From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] shotwell: Drop librest
Date: Thu, 24 Jul 2025 13:04:39 +0000
Message-ID: <428043.patch.0003a0cc9d1d@nixpkgs.nixlore.dev>
In-Reply-To: <428043@nixpkgs.nixlore.dev>
References: <428043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428043/commits/0003a0cc9d1d686349502b633118797741af770b
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/shotwell/-/commit/f779defe2b68396876c670dcb8735590a007c329
---
 pkgs/by-name/sh/shotwell/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sh/shotwell/package.nix b/pkgs/by-name/sh/shotwell/package.nix
index cfa106cf00a9..54484d5979e0 100644
--- a/pkgs/by-name/sh/shotwell/package.nix
+++ b/pkgs/by-name/sh/shotwell/package.nix
@@ -24,7 +24,6 @@
   gcr,
   libgee,
   gexiv2,
-  librest,
   gettext,
   desktop-file-utils,
   gdk-pixbuf,
@@ -81,7 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     glib-networking
     gdk-pixbuf
     librsvg
-    librest
     gcr
     adwaita-icon-theme
     libsecret
