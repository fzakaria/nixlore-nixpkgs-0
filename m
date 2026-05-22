From: "Alex Galvin" <alex.v.galvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/42] netbeans: remove deprecated imagemagick syntax
Date: Fri, 22 May 2026 00:19:25 +0000
Message-ID: <522846.patch.44dfe8a35e2b@nixpkgs.nixlore.dev>
In-Reply-To: <522846@nixpkgs.nixlore.dev>
References: <522846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522846/commits/44dfe8a35e2b62d9115eff293dd44a884fbe8272
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbeans/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/netbeans/package.nix b/pkgs/by-name/ne/netbeans/package.nix
index 6a45497cac80..4dd560336841 100644
--- a/pkgs/by-name/ne/netbeans/package.nix
+++ b/pkgs/by-name/ne/netbeans/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation {
       then
         mv netbeans_"$size"x"$size"x32.png $out/share/icons/hicolor/"$size"x"$size"/apps/netbeans.png
       else
-        convert -resize "$size"x"$size" netbeans_1024x1024x32.png $out/share/icons/hicolor/"$size"x"$size"/apps/netbeans.png
+        magick -resize "$size"x"$size" netbeans_1024x1024x32.png $out/share/icons/hicolor/"$size"x"$size"/apps/netbeans.png
       fi
     done;
 
