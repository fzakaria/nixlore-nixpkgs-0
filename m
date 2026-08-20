From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_08/13]_yaziPlugins.split-tabs:_0-unstable-2026-08-17_?= =?utf-8?q?=E2=86=92_0-unstable-2026-08-18?=
Date: Thu, 20 Aug 2026 20:19:19 +0000
Message-ID: <554809.patch.c5c0e44895f6@nixpkgs.nixlore.dev>
In-Reply-To: <554809@nixpkgs.nixlore.dev>
References: <554809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554809/commits/c5c0e44895f65479dcf62d9a81bb3d91b625af6e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/terrakok/split-tabs.yazi/compare/5adeacdbbbdf0907fdad3ea19adc3f4ece584245...d0531f49503003d669b98ebd468f5dddb90391ba
---
 pkgs/by-name/ya/yazi/plugins/split-tabs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/split-tabs/default.nix b/pkgs/by-name/ya/yazi/plugins/split-tabs/default.nix
index 9b7b99d36a6c..2c1037b080f8 100644
--- a/pkgs/by-name/ya/yazi/plugins/split-tabs/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/split-tabs/default.nix
@@ -6,13 +6,13 @@
 
 mkYaziPlugin {
   pname = "split-tabs.yazi";
-  version = "0-unstable-2026-08-17";
+  version = "0-unstable-2026-08-18";
 
   src = fetchFromGitHub {
     owner = "terrakok";
     repo = "split-tabs.yazi";
-    rev = "5adeacdbbbdf0907fdad3ea19adc3f4ece584245";
-    hash = "sha256-W+0wyc699FxBkrpvF68VjoFCZT8p70MJBGwYkaNq81U=";
+    rev = "d0531f49503003d669b98ebd468f5dddb90391ba";
+    hash = "sha256-25PnsplMhF9satXHA1Ow0bZSksoLwH2zpuqrEZ2aFjQ=";
   };
 
   meta = {
