From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] treewide: rename all references to xorg.xdm to xdm
Date: Sat, 10 Jan 2026 21:51:31 +0000
Message-ID: <478832.patch.3ddc2dd8315b@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/3ddc2dd8315b2b51801eee6ee7879bbd74d8ec9b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 6fe3c272d74c..66b7ce428ec8 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xdm,
   xcursorgen,
   xcmsdb,
   xclock,
@@ -149,7 +150,7 @@ let
     xclock
     xcmsdb
     xcursorgen
-    xorg.xdm
+    xdm
     xorg.xdpyinfo
     xorg.xdriinfo
     xorg.xev
