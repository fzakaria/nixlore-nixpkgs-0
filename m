From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odamex: move icons from not spec-compliant location
Date: Wed, 04 Mar 2026 01:07:43 +0000
Message-ID: <496421.patch.5ca0a4371a02@nixpkgs.nixlore.dev>
In-Reply-To: <496421@nixpkgs.nixlore.dev>
References: <496421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496421/commits/5ca0a4371a02648607d6b990f0d75f5ca80d829d
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odamex/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/od/odamex/package.nix b/pkgs/by-name/od/odamex/package.nix
index 23415fd3ff41..3687442072ad 100644
--- a/pkgs/by-name/od/odamex/package.nix
+++ b/pkgs/by-name/od/odamex/package.nix
@@ -131,11 +131,8 @@ stdenv.mkDerivation (finalAttrs: {
           for name in odamex odalaunch odasrv; do
             for size in 96 128 256 512; do
               install -Dm644 ../media/icon_"$name"_"$size".png \
-                $out/share/icons/hicolor/"$size"x"$size"/"$name".png
+                $out/share/icons/hicolor/"$size"x"$size"/apps/"$name".png
             done
-
-            install -Dm644 ../media/icon_"$name"_128.png \
-              $out/share/pixmaps/"$name".png
           done
         ''
     }
