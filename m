From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] treewide: rename all references to xorg.smproxy to smproxy
Date: Sat, 10 Jan 2026 21:51:24 +0000
Message-ID: <478832.patch.2813bc87976f@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/2813bc87976f3a0c5c7aebb4f7765b745c4f4467
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index c937a0ba9b76..a81c24bfca10 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  smproxy,
   setxkbmap,
   sessreg,
   makedepend,
@@ -134,7 +135,7 @@ let
     mkfontscale
     sessreg
     setxkbmap
-    xorg.smproxy
+    smproxy
     xorg.twm
     xorg.x11perf
     xorg.xauth
