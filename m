From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] treewide: rename all references to xorg.xcmsdb to xcmsdb
Date: Sat, 10 Jan 2026 21:51:29 +0000
Message-ID: <478832.patch.22c9c749a361@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/22c9c749a361fcff71ca7a10c46ea28e2dceda3e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index d93f2a5aac46..4428e4b2e97c 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xcmsdb,
   xclock,
   xbacklight,
   xauth,
@@ -145,7 +146,7 @@ let
     xauth
     xbacklight
     xclock
-    xorg.xcmsdb
+    xcmsdb
     xorg.xcursorgen
     xorg.xdm
     xorg.xdpyinfo
