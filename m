From: "Jasi" <jawsi@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libpng: 1.6.52 -> 1.6.53
Date: Sat, 17 Jan 2026 15:18:21 +0000
Message-ID: <481051.patch.b3e46e09431d@nixpkgs.nixlore.dev>
In-Reply-To: <481051@nixpkgs.nixlore.dev>
References: <481051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481051/commits/b3e46e09431df52b6cabc14222ea08c3c1cc278c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-
https://raw.githubusercontent.com/pnggroup/libpng/refs/tags/v1.6.53/CHANGES

(cherry picked from commit 22d8a9fdc070c43054e9c2ca4051272ade33a056)
---
 pkgs/development/libraries/libpng/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libpng/default.nix b/pkgs/development/libraries/libpng/default.nix
index 7af29dedd1ac..c16b6d4a17a2 100644
--- a/pkgs/development/libraries/libpng/default.nix
+++ b/pkgs/development/libraries/libpng/default.nix
@@ -20,11 +20,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libpng" + whenPatched "-apng";
-  version = "1.6.52";
+  version = "1.6.53";
 
   src = fetchurl {
     url = "mirror://sourceforge/libpng/libpng-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Nr1yYijsk6O2wi/bSelKZ7FvL+mzm3i3y2V3KWZmHMw=";
+    hash = "sha256-HT+4zMKTLQSqNmPiLvXvSQJENw9OVo14UBZQaHeNmNQ=";
   };
   postPatch =
     whenPatched "gunzip < ${patch_src} | patch -Np1"
