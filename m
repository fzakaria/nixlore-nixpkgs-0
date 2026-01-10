From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] treewide: rename all references to xorg.xpr to xpr
Date: Sat, 10 Jan 2026 21:51:51 +0000
Message-ID: <478832.patch.440fad6877b8@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/440fad6877b8d2eb4ebbba2e9d621a8c8f02e3be
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 8f753102061f..aed4f8ea0b48 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xpr,
   xprop,
   xmodmap,
   xmessage,
@@ -185,7 +186,7 @@ let
     xlsclients
     xmessage
     xmodmap
-    xorg.xpr
+    xpr
     xprop
     xorg.xrandr
     xorg.xrdb
