From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_yaziPlugins.gvfs:_0-unstable-2026-08-09_=E2=86=92_0?= =?utf-8?q?-unstable-2026-08-29?=
Date: Mon, 31 Aug 2026 09:41:49 +0000
Message-ID: <558317.patch.a6373a8a410b@nixpkgs.nixlore.dev>
In-Reply-To: <558317@nixpkgs.nixlore.dev>
References: <558317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558317/commits/a6373a8a410b3e67002b47fd1c9006c00812ae86
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/boydaihungst/gvfs.yazi/compare/ebdb87c9783d302a0129911c31c0ae3eb27a5c9f...a85d65961b0ce99b472dd6e83b99062be178450b
---
 pkgs/by-name/ya/yazi/plugins/gvfs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix b/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix
index 84c6e67eb636..8e6eea56c6af 100644
--- a/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "gvfs.yazi";
-  version = "0-unstable-2026-08-09";
+  version = "0-unstable-2026-08-29";
 
   src = fetchFromGitHub {
     owner = "boydaihungst";
     repo = "gvfs.yazi";
-    rev = "ebdb87c9783d302a0129911c31c0ae3eb27a5c9f";
-    hash = "sha256-0vW2LBv0r3N91wy5ajra8b0jPeLJ89iE0kP/meTVc7U=";
+    rev = "a85d65961b0ce99b472dd6e83b99062be178450b";
+    hash = "sha256-NCFdSNqSqrcbFsp8osnDhbzY2p2CyF5hzxQ1qG3TXwc=";
   };
 
   meta = {
