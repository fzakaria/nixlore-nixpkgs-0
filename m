From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gildas: 20261001_a -> 20261101_a
Date: Wed, 11 Nov 2026 14:18:34 +0000
Message-ID: <586739.patch.a76caa9490ba@nixpkgs.nixlore.dev>
In-Reply-To: <586739@nixpkgs.nixlore.dev>
References: <586739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586739/commits/a76caa9490ba2760507c64ab1ad12fe71f17b952
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gildas/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gildas/package.nix b/pkgs/by-name/gi/gildas/package.nix
index fe17ea6e5765..8de2b22a277a 100644
--- a/pkgs/by-name/gi/gildas/package.nix
+++ b/pkgs/by-name/gi/gildas/package.nix
@@ -26,8 +26,8 @@ let
 in
 
 stdenv.mkDerivation rec {
-  srcVersion = "oct26a";
-  version = "20261001_a";
+  srcVersion = "nov26a";
+  version = "20261101_a";
   pname = "gildas";
 
   src = fetchurl {
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
       "http://www.iram.fr/~gildas/dist/gildas-src-${srcVersion}.tar.xz"
       "http://www.iram.fr/~gildas/dist/archive/gildas/gildas-src-${srcVersion}.tar.xz"
     ];
-    hash = "sha256-5z7UFWxM4rFqhXiw/NwEpblPZT0dd8H8PB1MIaUqoqw=";
+    hash = "sha256-at99AX3snUISyIhKtPMKi4hmuEpph755PYCRBk9XU6c=";
   };
 
   nativeBuildInputs = [
