From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] treewide: rename all references to xorg.xlsatoms to xlsatoms
Date: Sat, 10 Jan 2026 21:51:45 +0000
Message-ID: <478832.patch.eed86ef5aaf8@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/eed86ef5aaf824e865134619a04c4d8d1681d278
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index ba6354451c3c..b7cc7e6fadda 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xlsatoms,
   xkill,
   xkbutils,
   xkbevd,
@@ -176,7 +177,7 @@ let
     xkbevd
     xkbutils
     xkill
-    xorg.xlsatoms
+    xlsatoms
     xorg.xlsclients
     xorg.xmessage
     xorg.xmodmap
