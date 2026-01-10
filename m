From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] treewide: rename all references to xorg.fontadobeutopia100dpi to font-adobe-utopia-100dpi
Date: Sat, 10 Jan 2026 21:52:05 +0000
Message-ID: <478832.patch.fd76bb8a8792@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/fd76bb8a879290f17f1a78ce3d8663b471c5ea9f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/x3/x3270/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/x3/x3270/package.nix b/pkgs/by-name/x3/x3270/package.nix
index 488d145c4488..d31fe102272f 100644
--- a/pkgs/by-name/x3/x3270/package.nix
+++ b/pkgs/by-name/x3/x3270/package.nix
@@ -12,7 +12,7 @@
   bdftopcf,
   mkfontscale,
   font-adobe-100dpi,
-  fontadobeutopia100dpi,
+  font-adobe-utopia-100dpi,
   fontbh100dpi,
   fontbhlucidatypewriter100dpi,
   fontbitstream100dpi,
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     bdftopcf
     mkfontscale
     font-adobe-100dpi
-    fontadobeutopia100dpi
+    font-adobe-utopia-100dpi
     fontbh100dpi
     fontbhlucidatypewriter100dpi
     fontbitstream100dpi
