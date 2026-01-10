From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] treewide: rename all references to xorg.makedepend to makedepend
Date: Sat, 10 Jan 2026 21:51:19 +0000
Message-ID: <478832.patch.3e7dd226dde8@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/3e7dd226dde844154bfb85e4f4dd15ca702ca4c8
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 5af4d67b1554..0a73ec652fb3 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  makedepend,
   luit,
   lndir,
   iceauth,
@@ -126,7 +127,7 @@ let
     xorg.libXpm
     lndir
     luit
-    xorg.makedepend
+    makedepend
     xorg.mkfontscale
     xorg.mkfontscale
     xorg.sessreg
