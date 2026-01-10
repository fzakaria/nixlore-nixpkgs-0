From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] treewide: rename all references to xorg.iceauth to iceauth
Date: Sat, 10 Jan 2026 21:51:09 +0000
Message-ID: <478832.patch.85ff82ab757f@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/85ff82ab757f78b28fbaf92b364689c25c42dce7
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 962a2fb2c251..05b4ce4df78a 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  iceauth,
   bdftopcf,
   font-encodings,
   mkfontscale,
@@ -119,7 +120,7 @@ let
     xfontsel
     bdftopcf
     xorg.fontutil
-    xorg.iceauth
+    iceauth
     xorg.libXpm
     xorg.lndir
     xorg.luit
