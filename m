From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_yaziPlugins.keep-preferences:_0-unstable-2026-08-05?= =?utf-8?q?_=E2=86=92_0-unstable-2026-09-24?=
Date: Thu, 24 Sep 2026 20:18:16 +0000
Message-ID: <566622.patch.cdd1aab9a79a@nixpkgs.nixlore.dev>
In-Reply-To: <566622@nixpkgs.nixlore.dev>
References: <566622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566622/commits/cdd1aab9a79a5fa8d6a28738a555bd115daa2647
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/XYenon/keep-preferences.yazi/compare/5ff553eab2ca15014cd07a8cdf93cc0063be0d6f...1e1fa5849a48690ff1398263c9595c31b618fe6f
---
 pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix b/pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix
index 2754bf42a7ee..ea030a95152c 100644
--- a/pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "keep-preferences.yazi";
-  version = "0-unstable-2026-08-05";
+  version = "0-unstable-2026-09-24";
 
   src = fetchFromGitHub {
     owner = "XYenon";
     repo = "keep-preferences.yazi";
-    rev = "5ff553eab2ca15014cd07a8cdf93cc0063be0d6f";
-    hash = "sha256-oeiumvTouv7k0JJxY7NuOqfiFDzOgIUOQO/G/2sYC1E=";
+    rev = "1e1fa5849a48690ff1398263c9595c31b618fe6f";
+    hash = "sha256-1pYrW7TzdkDTyh8uEGYyWROpPK3HxweJJbPxbreaE/w=";
   };
 
   meta = {
