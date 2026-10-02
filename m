From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_yaziPlugins.clipboard:_0-unstable-2026-08-27_?= =?utf-8?q?=E2=86=92_0-unstable-2026-09-25?=
Date: Fri, 02 Oct 2026 03:48:16 +0000
Message-ID: <569278.patch.b25ed4ec050b@nixpkgs.nixlore.dev>
In-Reply-To: <569278@nixpkgs.nixlore.dev>
References: <569278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569278/commits/b25ed4ec050bafee41bace6e1b5db63387296181
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/XYenon/clipboard.yazi/compare/b25ec9697df1855634dc98d225a436d9c6783cec...a2655fde94dbbea56aa0230a300ab64503df53f4
---
 pkgs/by-name/ya/yazi/plugins/clipboard/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/clipboard/default.nix b/pkgs/by-name/ya/yazi/plugins/clipboard/default.nix
index f1381160b911..d021178e3610 100644
--- a/pkgs/by-name/ya/yazi/plugins/clipboard/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/clipboard/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "clipboard.yazi";
-  version = "0-unstable-2026-08-27";
+  version = "0-unstable-2026-09-25";
 
   src = fetchFromGitHub {
     owner = "XYenon";
     repo = "clipboard.yazi";
-    rev = "b25ec9697df1855634dc98d225a436d9c6783cec";
-    hash = "sha256-zrlwx26aiCeWBWTcZQ+IlxjI6W2neg7kNyq7CHnTRk0=";
+    rev = "a2655fde94dbbea56aa0230a300ab64503df53f4";
+    hash = "sha256-Jh8mZQjU5bzo9yly36M6b3Jfz4bIUdMSIS43VM/i/j4=";
   };
 
   meta = {
