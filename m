From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] treewide: rename all references to xorg.xwud to xwud
Date: Sat, 10 Jan 2026 21:52:02 +0000
Message-ID: <478832.patch.9d10d3d04e5a@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/9d10d3d04e5a345016aec497b86c856564301b49
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index a04e1625a763..80dd9d9e7abe 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xwud,
   xwininfo,
   xwd,
   xvinfo,
@@ -204,7 +205,7 @@ let
     xvinfo
     xwd
     xwininfo
-    xorg.xwud
+    xwud
   ];
 in
 stdenv.mkDerivation {
