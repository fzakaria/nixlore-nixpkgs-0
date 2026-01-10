From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] treewide: rename all references to xorg.xbacklight to xbacklight
Date: Sat, 10 Jan 2026 21:51:27 +0000
Message-ID: <478832.patch.a9109b1b31e9@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/a9109b1b31e9fe944c2e2f9af9515a4bc3afcfd3
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index fea39a90edfb..4a8515ec8762 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xbacklight,
   xauth,
   x11perf,
   smproxy,
@@ -141,7 +142,7 @@ let
     xorg.twm
     x11perf
     xauth
-    xorg.xbacklight
+    xbacklight
     xorg.xclock
     xorg.xcmsdb
     xorg.xcursorgen
