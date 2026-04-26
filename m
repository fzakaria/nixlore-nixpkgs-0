From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xconsole: 1.1.0 -> 1.1.1
Date: Sun, 26 Apr 2026 08:30:27 +0000
Message-ID: <513627.patch.056eff12497c@nixpkgs.nixlore.dev>
In-Reply-To: <513627@nixpkgs.nixlore.dev>
References: <513627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513627/commits/056eff12497c9b0e98a4c058ec50ea8cdf3d40a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xconsole/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xc/xconsole/package.nix b/pkgs/by-name/xc/xconsole/package.nix
index 0bb173de971b..24dd6b66c74a 100644
--- a/pkgs/by-name/xc/xconsole/package.nix
+++ b/pkgs/by-name/xc/xconsole/package.nix
@@ -13,11 +13,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xconsole";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchurl {
     url = "mirror://xorg/individual/app/xconsole-${finalAttrs.version}.tar.xz";
-    hash = "sha256-DHdZeMrN2nbfyLWpcULxRaF30mIg3TB4ZtndYuc5EYk=";
+    hash = "sha256-1BKrvqJCPykwRDxD2xyD19DPK2d0Gbhu1Uql1H8HIyI=";
   };
 
   strictDeps = true;
