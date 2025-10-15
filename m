From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] equilux-theme: drop gnome-themes-extra dependency
Date: Wed, 15 Oct 2025 08:05:51 +0000
Message-ID: <452188.patch.708dc43f9e76@nixpkgs.nixlore.dev>
In-Reply-To: <452188@nixpkgs.nixlore.dev>
References: <452188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452188/commits/708dc43f9e7691db1f2026a88df40fc1e9418ea2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not change the resulting build.
---
 pkgs/by-name/eq/equilux-theme/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/eq/equilux-theme/package.nix b/pkgs/by-name/eq/equilux-theme/package.nix
index 785c3e0f68bd..04a6bd2032d2 100644
--- a/pkgs/by-name/eq/equilux-theme/package.nix
+++ b/pkgs/by-name/eq/equilux-theme/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   gnome-shell,
-  gnome-themes-extra,
   glib,
   libxml2,
   gtk-engine-murrine,
@@ -30,7 +29,6 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    gnome-themes-extra
     gdk-pixbuf
     librsvg
   ];
