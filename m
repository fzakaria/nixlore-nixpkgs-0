From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] treewide: rename all references to xorg.xvinfo to xvinfo
Date: Sat, 10 Jan 2026 21:51:59 +0000
Message-ID: <478832.patch.a3aed6904b4c@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/a3aed6904b4cbdf76363eab7b5aff614f1e7c95d
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index b3b8322fcc94..db8c270f4cf3 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xvinfo,
   xset,
   xsetroot,
   xrefresh,
@@ -198,7 +199,7 @@ let
     xrefresh
     xset
     xsetroot
-    xorg.xvinfo
+    xvinfo
     xorg.xwd
     xorg.xwininfo
     xorg.xwud
