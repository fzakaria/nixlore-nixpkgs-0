From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] gnome-maps: 50.3 -> 50.5
Date: Mon, 28 Sep 2026 13:37:26 +0000
Message-ID: <567877.patch.95de235c9d9f@nixpkgs.nixlore.dev>
In-Reply-To: <567877@nixpkgs.nixlore.dev>
References: <567877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567877/commits/95de235c9d9f2f57007bfa335e4efb878222cefa
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-maps/-/compare/50.3...50.5

Not-cherry-picked-because: GNOME 50.5 will only reach stable
---
 pkgs/by-name/gn/gnome-maps/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-maps/package.nix b/pkgs/by-name/gn/gnome-maps/package.nix
index 6c429e5a408e..6feabb5a7ba0 100644
--- a/pkgs/by-name/gn/gnome-maps/package.nix
+++ b/pkgs/by-name/gn/gnome-maps/package.nix
@@ -31,11 +31,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-maps";
-  version = "50.3";
+  version = "50.5";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-maps/${lib.versions.major finalAttrs.version}/gnome-maps-${finalAttrs.version}.tar.xz";
-    hash = "sha256-CJyo4Vq9cqyD2zhs7xnOveBe74t26qyBkGpLBTVUTiw=";
+    hash = "sha256-zUtwISjr7UEourEEiRc7mv0Mn1TwpOqUJAag0GSOayY=";
   };
 
   doCheck = !stdenv.hostPlatform.isDarwin;
