From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] listres: 1.0.6 -> 1.0.7
Date: Sun, 19 Apr 2026 19:10:36 +0000
Message-ID: <511520.patch.9c162876141c@nixpkgs.nixlore.dev>
In-Reply-To: <511520@nixpkgs.nixlore.dev>
References: <511520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511520/commits/9c162876141c6a67cad24a63a5aeef56b39263b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/listres/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/listres/package.nix b/pkgs/by-name/li/listres/package.nix
index f4fb53abc6c6..52f7146d402f 100644
--- a/pkgs/by-name/li/listres/package.nix
+++ b/pkgs/by-name/li/listres/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "listres";
-  version = "1.0.6";
+  version = "1.0.7";
 
   src = fetchurl {
     url = "mirror://xorg/individual/app/listres-${finalAttrs.version}.tar.xz";
-    hash = "sha256-TRxT79abplTyh34Vd+mUx4h0sFEvobBmbP/PRSruQ8o=";
+    hash = "sha256-173HNUpT83hkhzmbbV6oFp+sndrCx1HFMDg8d30a8Tk=";
   };
 
   strictDeps = true;
