From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] treewide: rename all references to xorg.xev to xev
Date: Sat, 10 Jan 2026 21:51:34 +0000
Message-ID: <478832.patch.7da95ec444be@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/7da95ec444be2366c6889254dc6f3e0884b1f36f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 65f28396e6ce..fd39cd5bbb31 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xev,
   xdriinfo,
   xdpyinfo,
   xdm,
@@ -155,7 +156,7 @@ let
     xdm
     xdpyinfo
     xdriinfo
-    xorg.xev
+    xev
     xorg.xeyes
     xorg.xfs
     xorg.xgamma
