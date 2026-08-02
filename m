From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] adapta-gtk-theme: remove unrecognized `configureFlags`
Date: Sun, 02 Aug 2026 22:00:24 +0000
Message-ID: <548594.patch.559a7d7b2eeb@nixpkgs.nixlore.dev>
In-Reply-To: <548594@nixpkgs.nixlore.dev>
References: <548594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548594/commits/559a7d7b2eeb3505995cb55e602536e8cfe470f2
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~
configure flags: --prefix=/nix/store/w7r75pckgl3jdp438hhx4h2z052fm81q-adapta-gtk-theme-3.95.0.11 --disable-gtk_legacy --disable-gtk_next --disable-unity --enable-parallel
configure: WARNING: unrecognized options: --disable-gtk_legacy, --disable-unity
~~~
---
 pkgs/by-name/ad/adapta-gtk-theme/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ad/adapta-gtk-theme/package.nix b/pkgs/by-name/ad/adapta-gtk-theme/package.nix
index e301979beac2..c9e84709e640 100644
--- a/pkgs/by-name/ad/adapta-gtk-theme/package.nix
+++ b/pkgs/by-name/ad/adapta-gtk-theme/package.nix
@@ -53,9 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   configureFlags = [
-    "--disable-gtk_legacy"
     "--disable-gtk_next"
-    "--disable-unity"
     "--enable-parallel"
   ];
 
