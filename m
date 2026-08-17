From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/7]_yaziPlugins.gvfs:_0-unstable-2026-07-31_=E2=86=92_0?= =?utf-8?q?-unstable-2026-08-09?=
Date: Mon, 17 Aug 2026 09:56:37 +0000
Message-ID: <553590.patch.155ad37b3c6c@nixpkgs.nixlore.dev>
In-Reply-To: <553590@nixpkgs.nixlore.dev>
References: <553590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553590/commits/155ad37b3c6c54162d7208825a494f9253978c99
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/boydaihungst/gvfs.yazi/compare/cb7084d4bb0a72e4d3db8ff02eab1e5fbb358144...ebdb87c9783d302a0129911c31c0ae3eb27a5c9f
---
 pkgs/by-name/ya/yazi/plugins/gvfs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix b/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix
index 6ea15f8db8fe..84c6e67eb636 100644
--- a/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "gvfs.yazi";
-  version = "0-unstable-2026-07-31";
+  version = "0-unstable-2026-08-09";
 
   src = fetchFromGitHub {
     owner = "boydaihungst";
     repo = "gvfs.yazi";
-    rev = "cb7084d4bb0a72e4d3db8ff02eab1e5fbb358144";
-    hash = "sha256-GpcCITgdwn8pQHGPRHWeDwGkI1l9vwafmSSCIIIVvoQ=";
+    rev = "ebdb87c9783d302a0129911c31c0ae3eb27a5c9f";
+    hash = "sha256-0vW2LBv0r3N91wy5ajra8b0jPeLJ89iE0kP/meTVc7U=";
   };
 
   meta = {
