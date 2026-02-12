From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hevea: 2.37 -> 2.38
Date: Thu, 12 Feb 2026 23:16:52 +0000
Message-ID: <489953.patch.10dd8618b720@nixpkgs.nixlore.dev>
In-Reply-To: <489953@nixpkgs.nixlore.dev>
References: <489953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489953/commits/10dd8618b720c9f20760ccfe6fdd5c8e84317e4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hevea/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/hevea/package.nix b/pkgs/by-name/he/hevea/package.nix
index b3f0985c59d2..ab3d075cf7a6 100644
--- a/pkgs/by-name/he/hevea/package.nix
+++ b/pkgs/by-name/he/hevea/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hevea";
-  version = "2.37";
+  version = "2.38";
 
   src = fetchurl {
     url = "https://hevea.inria.fr/distri/hevea-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-tuk/B/WBedZbTrfoxKXV9otKJfEEwCmmL8kVTpPhr1k=";
+    sha256 = "sha256-ciA4BlAHIm8Po95GKRJylNLim/u8QQQsg6Vw+gxFWkc=";
   };
 
   strictDeps = true;
