From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/5]_yaziPlugins.keep-preferences:_0-unstable-2026-07-15?= =?utf-8?q?_=E2=86=92_0-unstable-2026-08-05?=
Date: Wed, 05 Aug 2026 17:26:35 +0000
Message-ID: <549600.patch.89a50f346123@nixpkgs.nixlore.dev>
In-Reply-To: <549600@nixpkgs.nixlore.dev>
References: <549600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549600/commits/89a50f3461236ea9951a984b17f199a83aadc445
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/XYenon/keep-preferences.yazi/compare/0d32befc027b2ad31b8893bb2832f0f160442a0c...5ff553eab2ca15014cd07a8cdf93cc0063be0d6f
---
 pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix b/pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix
index 406be6db7b24..2754bf42a7ee 100644
--- a/pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "keep-preferences.yazi";
-  version = "0-unstable-2026-07-15";
+  version = "0-unstable-2026-08-05";
 
   src = fetchFromGitHub {
     owner = "XYenon";
     repo = "keep-preferences.yazi";
-    rev = "0d32befc027b2ad31b8893bb2832f0f160442a0c";
-    hash = "sha256-fdZIouyrWxcFGv51NVYylQRba6PGEzFqEP6mrUQiC9s=";
+    rev = "5ff553eab2ca15014cd07a8cdf93cc0063be0d6f";
+    hash = "sha256-oeiumvTouv7k0JJxY7NuOqfiFDzOgIUOQO/G/2sYC1E=";
   };
 
   meta = {
