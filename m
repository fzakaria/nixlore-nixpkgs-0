From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_yaziPlugins.starship:_0-unstable-2026-03-22_?= =?utf-8?q?=E2=86=92_0-unstable-2026-06-14?=
Date: Mon, 15 Jun 2026 14:30:34 +0000
Message-ID: <531969.patch.b7759b11f1bf@nixpkgs.nixlore.dev>
In-Reply-To: <531969@nixpkgs.nixlore.dev>
References: <531969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531969/commits/b7759b11f1bff67b9801d222d5013e47450d24ed
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/Rolv-Apneseth/starship.yazi/compare/a83710153ab5625a64ef98d55e6ddad480a3756f...159eaba5b5052bf78ff6cfbfe4e527b946818c82
---
 pkgs/by-name/ya/yazi/plugins/starship/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/starship/default.nix b/pkgs/by-name/ya/yazi/plugins/starship/default.nix
index 7f9f40d8a45e..36348ba2902b 100644
--- a/pkgs/by-name/ya/yazi/plugins/starship/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/starship/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "starship.yazi";
-  version = "0-unstable-2026-03-22";
+  version = "0-unstable-2026-06-14";
 
   src = fetchFromGitHub {
     owner = "Rolv-Apneseth";
     repo = "starship.yazi";
-    rev = "a83710153ab5625a64ef98d55e6ddad480a3756f";
-    hash = "sha256-CPRVJVunBLwFLCoj+XfoIIwrrwHxqoElbskCXZgFraw=";
+    rev = "159eaba5b5052bf78ff6cfbfe4e527b946818c82";
+    hash = "sha256-I21to4cxlszRpsb58cvsmwX7VglQBSJC0rrsFIltzC8=";
   };
 
   meta = {
