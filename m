From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_09/13]_yaziPlugins.starship:_0-unstable-2026-06-14_?= =?utf-8?q?=E2=86=92_0-unstable-2026-08-17?=
Date: Thu, 20 Aug 2026 20:19:20 +0000
Message-ID: <554809.patch.e1d691e4bc92@nixpkgs.nixlore.dev>
In-Reply-To: <554809@nixpkgs.nixlore.dev>
References: <554809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554809/commits/e1d691e4bc92ffa95effaad8f28bc873887baeec
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/Rolv-Apneseth/starship.yazi/compare/159eaba5b5052bf78ff6cfbfe4e527b946818c82...ea92cf49380466f07231c952b409831e6afd2156
---
 pkgs/by-name/ya/yazi/plugins/starship/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/starship/default.nix b/pkgs/by-name/ya/yazi/plugins/starship/default.nix
index 36348ba2902b..676bde75486f 100644
--- a/pkgs/by-name/ya/yazi/plugins/starship/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/starship/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "starship.yazi";
-  version = "0-unstable-2026-06-14";
+  version = "0-unstable-2026-08-17";
 
   src = fetchFromGitHub {
     owner = "Rolv-Apneseth";
     repo = "starship.yazi";
-    rev = "159eaba5b5052bf78ff6cfbfe4e527b946818c82";
-    hash = "sha256-I21to4cxlszRpsb58cvsmwX7VglQBSJC0rrsFIltzC8=";
+    rev = "ea92cf49380466f07231c952b409831e6afd2156";
+    hash = "sha256-Jvoc/7YaOOppu8K2lJaVgiuBIyanRHHjEA6ZvnrFtiQ=";
   };
 
   meta = {
