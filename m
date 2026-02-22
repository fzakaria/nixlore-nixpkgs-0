From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce4-whiskermenu-plugin: 2.10.0 -> 2.10.1
Date: Sun, 22 Feb 2026 15:47:04 +0000
Message-ID: <493074.patch.c6ac83aabef2@nixpkgs.nixlore.dev>
In-Reply-To: <493074@nixpkgs.nixlore.dev>
References: <493074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493074/commits/c6ac83aabef21fed0adb02a1470c575b0f489708
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-whiskermenu-plugin/-/compare/xfce4-whiskermenu-plugin-2.10.0...xfce4-whiskermenu-plugin-2.10.1
---
 pkgs/by-name/xf/xfce4-whiskermenu-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-whiskermenu-plugin/package.nix b/pkgs/by-name/xf/xfce4-whiskermenu-plugin/package.nix
index 9652f3e5d14b..e96f94d78160 100644
--- a/pkgs/by-name/xf/xfce4-whiskermenu-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-whiskermenu-plugin/package.nix
@@ -22,14 +22,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-whiskermenu-plugin";
-  version = "2.10.0";
+  version = "2.10.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "panel-plugins";
     repo = "xfce4-whiskermenu-plugin";
     tag = "xfce4-whiskermenu-plugin-${finalAttrs.version}";
-    hash = "sha256-2FACsP6mKx0k91xG3DaVS6hdvdLrjLu9Y9rVOW6PZ3M=";
+    hash = "sha256-mSACaLwC7G2NBg7JbK59hwpkaSnQE4nsfSH1oABdOso=";
   };
 
   strictDeps = true;
