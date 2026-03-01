From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cgal_5: 5.6.2 -> 5.6.3
Date: Sun, 01 Mar 2026 10:02:57 +0000
Message-ID: <495476.patch.1a9cf6dbb82e@nixpkgs.nixlore.dev>
In-Reply-To: <495476@nixpkgs.nixlore.dev>
References: <495476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495476/commits/1a9cf6dbb82e48ba4aaf4adb21a1154953640c90
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cgal/5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cg/cgal/5.nix b/pkgs/by-name/cg/cgal/5.nix
index 345d123f5d01..9810a46160c6 100644
--- a/pkgs/by-name/cg/cgal/5.nix
+++ b/pkgs/by-name/cg/cgal/5.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cgal";
-  version = "5.6.2";
+  version = "5.6.3";
 
   src = fetchurl {
     url = "https://github.com/CGAL/cgal/releases/download/v${finalAttrs.version}/CGAL-${finalAttrs.version}.tar.xz";
-    hash = "sha256-RY9g346PHy/a2TyPJOGqj0sJXMYaFPrIG5BoDXMGpC4=";
+    hash = "sha256-FcdDyzldGghVuQYlJfOuDNQEhkiaz+fOFFfDcQqzQRE=";
   };
 
   # note: optional component libCGAL_ImageIO would need zlib and opengl;
