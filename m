From: "Alex Galvin" <alex.v.galvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/42] freedroid: remove deprecated imagemagick syntax
Date: Fri, 22 May 2026 00:19:18 +0000
Message-ID: <522846.patch.8fd64f080a48@nixpkgs.nixlore.dev>
In-Reply-To: <522846@nixpkgs.nixlore.dev>
References: <522846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522846/commits/8fd64f080a48f847abac48616e53aa03da25afe2
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freedroid/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freedroid/package.nix b/pkgs/by-name/fr/freedroid/package.nix
index e07476a0d96c..dbf4f2d3febf 100644
--- a/pkgs/by-name/fr/freedroid/package.nix
+++ b/pkgs/by-name/fr/freedroid/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     mkdir -p $out/share/icons/hicolor/32x32/apps
-    convert graphics/paraicon.bmp $out/share/icons/hicolor/32x32/apps/freedroid.png
+    magick graphics/paraicon.bmp $out/share/icons/hicolor/32x32/apps/freedroid.png
   '';
 
   desktopItems = [
