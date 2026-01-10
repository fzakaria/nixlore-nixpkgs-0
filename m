From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] treewide: rename all references to xorg.xgamma to xgamma
Date: Sat, 10 Jan 2026 21:51:37 +0000
Message-ID: <478832.patch.2e8d36031393@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/2e8d36031393a0dc3954db7a8cb8a505509a3362
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 556cf1229ec5..52ca9ab004cf 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xgamma,
   xfs,
   xeyes,
   xev,
@@ -161,7 +162,7 @@ let
     xev
     xeyes
     xfs
-    xorg.xgamma
+    xgamma
     xorg.xhost
     xorg.xinput
     xorg.xkbcomp
