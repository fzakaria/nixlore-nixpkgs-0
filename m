From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_yaziPlugins.restore:_0-unstable-2026-04-04_?= =?utf-8?q?=E2=86=92_0-unstable-2026-07-22?=
Date: Thu, 23 Jul 2026 20:02:09 +0000
Message-ID: <544999.patch.a718e78415ed@nixpkgs.nixlore.dev>
In-Reply-To: <544999@nixpkgs.nixlore.dev>
References: <544999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544999/commits/a718e78415ed423a50b2399adc88b79252454684
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/boydaihungst/restore.yazi/compare/0e0870460b9b74c5ae98b7f96c7c26a9a274ce6d...7bfcfcbda078b7e51d1ff9a62db9c654a3952fa4
---
 pkgs/by-name/ya/yazi/plugins/restore/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/restore/default.nix b/pkgs/by-name/ya/yazi/plugins/restore/default.nix
index f74f703e9a35..9b6fd1544a70 100644
--- a/pkgs/by-name/ya/yazi/plugins/restore/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/restore/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "restore.yazi";
-  version = "0-unstable-2026-04-04";
+  version = "0-unstable-2026-07-22";
 
   src = fetchFromGitHub {
     owner = "boydaihungst";
     repo = "restore.yazi";
-    rev = "0e0870460b9b74c5ae98b7f96c7c26a9a274ce6d";
-    hash = "sha256-rDsyMF5IEBHx+fJ0oYTCCQAlTSquUcOkFLC4Lmbuz6k=";
+    rev = "7bfcfcbda078b7e51d1ff9a62db9c654a3952fa4";
+    hash = "sha256-pmyS1rU5C6U9LloGoDFB8s6GwoMqG1Jve5OFooI64tU=";
   };
 
   meta = {
