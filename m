From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups-bjnp: set license to gpl2Only
Date: Wed, 26 Aug 2026 09:57:40 +0000
Message-ID: <556689.patch.9c6dcc005d0e@nixpkgs.nixlore.dev>
In-Reply-To: <556689@nixpkgs.nixlore.dev>
References: <556689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556689/commits/9c6dcc005d0ead1b4f3d8249f1c282d01baf410b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://sourceforge.net/p/cups-bjnp/code/HEAD/tree/trunk/COPYING
---
 pkgs/by-name/cu/cups-bjnp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cu/cups-bjnp/package.nix b/pkgs/by-name/cu/cups-bjnp/package.nix
index 6a751adf7fdd..7ec11010d588 100644
--- a/pkgs/by-name/cu/cups-bjnp/package.nix
+++ b/pkgs/by-name/cu/cups-bjnp/package.nix
@@ -39,5 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "http://cups-bjnp.sourceforge.net";
     platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Plus;
   };
 })
