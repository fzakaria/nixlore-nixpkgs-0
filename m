From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/4]_yaziPlugins.keep-preferences:_0-unstable-2026-05-25?= =?utf-8?q?_=E2=86=92_0-unstable-2026-07-15?=
Date: Thu, 16 Jul 2026 15:27:01 +0000
Message-ID: <542624.patch.b3fbdcfcc0fc@nixpkgs.nixlore.dev>
In-Reply-To: <542624@nixpkgs.nixlore.dev>
References: <542624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542624/commits/b3fbdcfcc0fc611dee52e89cefb3aae05ea894d5
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/XYenon/keep-preferences.yazi/compare/45d93faa8f1da3f4c2fabf68398204fd576705f7...0d32befc027b2ad31b8893bb2832f0f160442a0c
---
 pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix b/pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix
index 44495c862b37..406be6db7b24 100644
--- a/pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "keep-preferences.yazi";
-  version = "0-unstable-2026-05-25";
+  version = "0-unstable-2026-07-15";
 
   src = fetchFromGitHub {
     owner = "XYenon";
     repo = "keep-preferences.yazi";
-    rev = "45d93faa8f1da3f4c2fabf68398204fd576705f7";
-    hash = "sha256-uNReRmj9slKE/7WYA0gfE5eTO60CdFrFMH1/V3GwvFg=";
+    rev = "0d32befc027b2ad31b8893bb2832f0f160442a0c";
+    hash = "sha256-fdZIouyrWxcFGv51NVYylQRba6PGEzFqEP6mrUQiC9s=";
   };
 
   meta = {
