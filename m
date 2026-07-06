From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/6]_yaziPlugins.rsync:_0-unstable-2026-03-07_=E2=86=92_?= =?utf-8?q?1.0.1?=
Date: Mon, 06 Jul 2026 16:21:03 +0000
Message-ID: <539004.patch.bc5469ca0ab2@nixpkgs.nixlore.dev>
In-Reply-To: <539004@nixpkgs.nixlore.dev>
References: <539004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539004/commits/bc5469ca0ab2ff9503fd7204d3a565c6dc7b60e7
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/GianniBYoung/rsync.yazi/compare/44f6979e5739c04039b1a8b0a04b2e2cb6cde46c...b5c657ac0790f9b5ecf414ad7cd23f1a3d29df7e
---
 pkgs/by-name/ya/yazi/plugins/rsync/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/rsync/default.nix b/pkgs/by-name/ya/yazi/plugins/rsync/default.nix
index 916119c8eb2a..7b81e37658c8 100644
--- a/pkgs/by-name/ya/yazi/plugins/rsync/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/rsync/default.nix
@@ -5,12 +5,12 @@
 }:
 mkYaziPlugin {
   pname = "rsync.yazi";
-  version = "0-unstable-2026-03-07";
+  version = "1.0.1";
   src = fetchFromGitHub {
     owner = "GianniBYoung";
     repo = "rsync.yazi";
-    rev = "44f6979e5739c04039b1a8b0a04b2e2cb6cde46c";
-    hash = "sha256-54tXRwE1a+aq2cP4+ErXKQoHhUNx630sJZqiJpbrFT4=";
+    tag = "v1.0.1";
+    hash = "sha256-dwxbtfDOXmlZzH9Tetb71pGteP7lbOE59E+Ajl/bd3c=";
   };
 
   meta = {
