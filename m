From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] graphicsmagick: add jxl support
Date: Sat, 31 Jan 2026 12:39:23 +0000
Message-ID: <485611.patch.15c2b2b3112b@nixpkgs.nixlore.dev>
In-Reply-To: <485611@nixpkgs.nixlore.dev>
References: <485611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485611/commits/15c2b2b3112ba51e99a4a10f93c5ceee55b86ca6
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphicsmagick/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gr/graphicsmagick/package.nix b/pkgs/by-name/gr/graphicsmagick/package.nix
index 10cfc0cba3d5..319324bf65da 100644
--- a/pkgs/by-name/gr/graphicsmagick/package.nix
+++ b/pkgs/by-name/gr/graphicsmagick/package.nix
@@ -10,6 +10,7 @@
   graphviz,
   libX11,
   libjpeg,
+  libjxl,
   libpng,
   libtiff,
   libtool,
@@ -47,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     graphviz
     libX11
     libjpeg
+    libjxl
     libpng
     libtiff
     libtool
