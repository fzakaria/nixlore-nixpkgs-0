From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkfontdir: 1.2.3 -> 1.2.4
Date: Sun, 19 Apr 2026 03:12:13 +0000
Message-ID: <511300.patch.6c4ea36aa2a0@nixpkgs.nixlore.dev>
In-Reply-To: <511300@nixpkgs.nixlore.dev>
References: <511300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511300/commits/6c4ea36aa2a000b29975b2923592c448d6ef4b90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mkfontscale/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mk/mkfontscale/package.nix b/pkgs/by-name/mk/mkfontscale/package.nix
index 4b3e08ccd754..cd05454e56a0 100644
--- a/pkgs/by-name/mk/mkfontscale/package.nix
+++ b/pkgs/by-name/mk/mkfontscale/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mkfontscale";
-  version = "1.2.3";
+  version = "1.2.4";
 
   src = fetchurl {
     url = "mirror://xorg/individual/app/mkfontscale-${finalAttrs.version}.tar.xz";
-    hash = "sha256-KSHNw0TxrO4EvNbqHilWXBMIJjAG4TSp7jjPnJ1v514=";
+    hash = "sha256-oBSSoXqbbA7j+S7leIUOMFMVufKY2l8AahzUtR2wGl4=";
   };
 
   strictDeps = true;
