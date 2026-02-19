From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ut1999: move icon to spec-compliant location
Date: Thu, 19 Feb 2026 02:48:44 +0000
Message-ID: <491957.patch.b4bbeb8a9fdc@nixpkgs.nixlore.dev>
In-Reply-To: <491957@nixpkgs.nixlore.dev>
References: <491957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491957/commits/b4bbeb8a9fdc6269653bae785730caf6d96b07dc
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/ut1999/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
index 28f6e08c72d6..b069bca8eac8 100644
--- a/pkgs/by-name/ut/ut1999/package.nix
+++ b/pkgs/by-name/ut/ut1999/package.nix
@@ -160,7 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
       ln -s "$out/${systemDir}/ut-bin" "$out/bin/ut1999"
       ln -s "$out/${systemDir}/ucc-bin" "$out/bin/ut1999-ucc"
 
-      install -D "${./ut1999.svg}" "$out/share/pixmaps/ut1999.svg"
+      install -D "${./ut1999.svg}" "$out/share/icons/hicolor/scalable/apps/ut1999.svg"
       for size in 16 24 32 48 64 128 192 256; do
         square=$(printf "%sx%s" $size $size)
         ${imagemagick}/bin/magick -background none ${./ut1999.svg} -resize $square ut1999_$square.png
