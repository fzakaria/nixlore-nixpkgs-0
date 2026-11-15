From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmag: 1.0.8 -> 1.0.9
Date: Sun, 15 Nov 2026 22:59:24 +0000
Message-ID: <588787.patch.a9f1e07372e0@nixpkgs.nixlore.dev>
In-Reply-To: <588787@nixpkgs.nixlore.dev>
References: <588787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588787/commits/a9f1e07372e012f75f6913a384d71ee8b7a35b4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmag/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xm/xmag/package.nix b/pkgs/by-name/xm/xmag/package.nix
index fee3b821ffb5..51a0743a34cc 100644
--- a/pkgs/by-name/xm/xmag/package.nix
+++ b/pkgs/by-name/xm/xmag/package.nix
@@ -13,11 +13,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xmag";
-  version = "1.0.8";
+  version = "1.0.9";
 
   src = fetchurl {
     url = "mirror://xorg/individual/app/xmag-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Mm08WD15W7U6xgnRROf3+xSZurp+rsFLjmzSMuoGlTI=";
+    hash = "sha256-h9gsDAjATvGpmIcFo1BilWUHd7Jt6ul62pahcgmCwCQ=";
   };
 
   strictDeps = true;
