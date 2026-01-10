From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] treewide: rename all references to xorg.xrefresh to xrefresh
Date: Sat, 10 Jan 2026 21:51:54 +0000
Message-ID: <478832.patch.13e1c3dfc733@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/13e1c3dfc7332d9fdac016aeb526b08aad186993
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 0955e0c34ad2..657df19d9511 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xrefresh,
   xrdb,
   xrandr,
   xpr,
@@ -192,7 +193,7 @@ let
     xprop
     xrandr
     xrdb
-    xorg.xrefresh
+    xrefresh
     xorg.xset
     xorg.xsetroot
     xorg.xvinfo
