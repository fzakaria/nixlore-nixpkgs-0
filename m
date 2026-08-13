From: "Mathijs" <79464596+CouldBeMathijs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-boxes: update package description
Date: Thu, 13 Aug 2026 09:57:10 +0000
Message-ID: <552230.patch.1c64b9a6c64a@nixpkgs.nixlore.dev>
In-Reply-To: <552230@nixpkgs.nixlore.dev>
References: <552230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552230/commits/1c64b9a6c64a8372d6cfa2747c2516ada089e7fb
X-GitHub-Login: CouldBeMathijs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous description made mention of GNOME 3, which is outdated, and remote accessing, which was superseded by gnome-connections
---
 pkgs/by-name/gn/gnome-boxes/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnome-boxes/package.nix b/pkgs/by-name/gn/gnome-boxes/package.nix
index 48df56993ca5..0cc0a8d4bf67 100644
--- a/pkgs/by-name/gn/gnome-boxes/package.nix
+++ b/pkgs/by-name/gn/gnome-boxes/package.nix
@@ -132,7 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    description = "Simple GNOME 3 application to access remote or virtual systems";
+    description = "Simple GNOME application to access virtual systems";
     mainProgram = "gnome-boxes";
     homepage = "https://apps.gnome.org/Boxes/";
     license = lib.licenses.lgpl2Plus;
