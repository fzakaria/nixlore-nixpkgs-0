From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lndir: 1.0.5 -> 1.0.6
Date: Tue, 18 Aug 2026 20:29:46 +0000
Message-ID: <554051.patch.17e5e45040be@nixpkgs.nixlore.dev>
In-Reply-To: <554051@nixpkgs.nixlore.dev>
References: <554051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554051/commits/17e5e45040be2135c140951ca269f2a51e4f425f
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://www.mail-archive.com/xorg-announce@lists.x.org/msg01945.html
---
 pkgs/by-name/ln/lndir/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ln/lndir/package.nix b/pkgs/by-name/ln/lndir/package.nix
index 9e18819a4947..fb1c82eb37f9 100644
--- a/pkgs/by-name/ln/lndir/package.nix
+++ b/pkgs/by-name/ln/lndir/package.nix
@@ -7,11 +7,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "lndir";
-  version = "1.0.5";
+  version = "1.0.6";
 
   src = fetchurl {
     url = "mirror://xorg/individual/util/lndir-${finalAttrs.version}.tar.xz";
-    hash = "sha256-O2VXelV1zOCVZk9UkhZKlpQYAP5ikKEjcx1H8+cQTds=";
+    hash = "sha256-GPbWZOUolLfe4NL8mxceDlhWblCR5E+VNfEObZQZEqQ=";
   };
 
   strictDeps = true;
