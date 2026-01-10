From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] treewide: rename all references to xorg.sessreg to sessreg
Date: Sat, 10 Jan 2026 21:51:22 +0000
Message-ID: <478832.patch.d380a174e53e@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/d380a174e53e569f297b9daff239c941c6fca725
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index a430f4fc8f49..d0646d383b8a 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  sessreg,
   makedepend,
   luit,
   lndir,
@@ -130,7 +131,7 @@ let
     makedepend
     mkfontscale
     mkfontscale
-    xorg.sessreg
+    sessreg
     xorg.setxkbmap
     xorg.smproxy
     xorg.twm
