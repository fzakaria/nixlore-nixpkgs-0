From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] treewide: rename all references to xorg.xkill to xkill
Date: Sat, 10 Jan 2026 21:51:44 +0000
Message-ID: <478832.patch.4de0af28bb57@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/4de0af28bb5757633f4bd5ac5e228665ae2b93e4
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 3200f80a9582..ba6354451c3c 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xkill,
   xkbutils,
   xkbevd,
   xkbcomp,
@@ -174,7 +175,7 @@ let
     xkbcomp
     xkbevd
     xkbutils
-    xorg.xkill
+    xkill
     xorg.xlsatoms
     xorg.xlsclients
     xorg.xmessage
