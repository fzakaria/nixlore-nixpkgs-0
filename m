From: "Alex Galvin" <alex.v.galvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/42] yourkit-java: remove deprecated imagemagick syntax
Date: Fri, 22 May 2026 00:19:36 +0000
Message-ID: <522846.patch.ba05749c6ac9@nixpkgs.nixlore.dev>
In-Reply-To: <522846@nixpkgs.nixlore.dev>
References: <522846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522846/commits/ba05749c6ac94442d088a3a85f0095205dd6c2cd
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yourkit-java/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/yo/yourkit-java/package.nix b/pkgs/by-name/yo/yourkit-java/package.nix
index cfd70a83d272..e4f3c0b2201a 100644
--- a/pkgs/by-name/yo/yourkit-java/package.nix
+++ b/pkgs/by-name/yo/yourkit-java/package.nix
@@ -68,7 +68,7 @@ stdenvNoCC.mkDerivation {
     cp ${./forbid-desktop-item-creation} $out/bin/forbid-desktop-item-creation
     mv $out/bin/profiler.sh $out/bin/yourkit-java-profiler
     mkdir -p $out/share/icons
-    convert $out/bin/profiler.ico\[0] \
+    magick $out/bin/profiler.ico\[0] \
             -size 256x256 \
             $out/share/icons/yourkit-java-profiler.png
     rm $out/bin/profiler.ico
