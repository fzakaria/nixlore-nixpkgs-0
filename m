From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] treewide: rename all references to xorg.xclock to xclock
Date: Sat, 10 Jan 2026 21:51:28 +0000
Message-ID: <478832.patch.229ffbecd51d@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/229ffbecd51d43293b0504cb05692c0cb45c8008
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 4a8515ec8762..d93f2a5aac46 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xclock,
   xbacklight,
   xauth,
   x11perf,
@@ -143,7 +144,7 @@ let
     x11perf
     xauth
     xbacklight
-    xorg.xclock
+    xclock
     xorg.xcmsdb
     xorg.xcursorgen
     xorg.xdm
