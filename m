From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swingsane: move icon to spec-compliant location
Date: Mon, 02 Mar 2026 10:53:26 +0000
Message-ID: <495786.patch.9ec89cbf7a48@nixpkgs.nixlore.dev>
In-Reply-To: <495786@nixpkgs.nixlore.dev>
References: <495786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495786/commits/9ec89cbf7a48fe0a354d20d3d1053e3aa186d18f
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swingsane/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/swingsane/package.nix b/pkgs/by-name/sw/swingsane/package.nix
index 36a55e6b9fe2..eeb3143ef9c5 100644
--- a/pkgs/by-name/sw/swingsane/package.nix
+++ b/pkgs/by-name/sw/swingsane/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
       install -v -D -m 755 swingsane $out/bin/swingsane
 
       unzip -j swingsane-${finalAttrs.version}.jar "com/swingsane/images/*.png"
-      install -v -D -m 644 swingsane_512x512.png $out/share/pixmaps/swingsane.png
+      install -v -D -m 644 swingsane_512x512.png $out/share/icons/hicolor/512x512/apps/swingsane.png
 
       cp -v -r ${desktopItem}/share/applications $out/share
     '';
