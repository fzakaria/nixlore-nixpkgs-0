From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] treewide: rename all references to xorg.xlsclients to xlsclients
Date: Sat, 10 Jan 2026 21:51:46 +0000
Message-ID: <478832.patch.f4ab4268ec82@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/f4ab4268ec829265d5290025b66216cbf2446315
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index b7cc7e6fadda..7c938b258c23 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xlsclients,
   xlsatoms,
   xkill,
   xkbutils,
@@ -178,7 +179,7 @@ let
     xkbutils
     xkill
     xlsatoms
-    xorg.xlsclients
+    xlsclients
     xorg.xmessage
     xorg.xmodmap
     xorg.xpr
