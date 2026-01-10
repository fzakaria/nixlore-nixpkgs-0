From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] treewide: rename all references to xorg.xkbevd to xkbevd
Date: Sat, 10 Jan 2026 21:51:42 +0000
Message-ID: <478832.patch.73c72c4c7c80@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/73c72c4c7c80e9b991bc931df1d7a9008ad9283e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 39790c0a29f9..b237fa44356f 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xkbevd,
   xkbcomp,
   xinput,
   xinit,
@@ -170,7 +171,7 @@ let
     xhost
     xinput
     xkbcomp
-    xorg.xkbevd
+    xkbevd
     xorg.xkbutils
     xorg.xkill
     xorg.xlsatoms
