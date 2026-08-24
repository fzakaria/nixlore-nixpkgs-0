From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/4]_yaziPlugins.recycle-bin:_0-unstable-2026-01-17_?= =?utf-8?q?=E2=86=92_1.1.1?=
Date: Mon, 24 Aug 2026 17:30:14 +0000
Message-ID: <556135.patch.f9d62dd21061@nixpkgs.nixlore.dev>
In-Reply-To: <556135@nixpkgs.nixlore.dev>
References: <556135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556135/commits/f9d62dd210617186f6d39f3920253bdb654b4463
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/uhs-robert/recycle-bin.yazi/compare/fa687116c46a784e664ef96619b32abf51f29b06...fe48a02778574b59ea15e289895f896a4e7e14eb
---
 pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix b/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix
index 261185b749b6..989625bc00db 100644
--- a/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "recycle-bin.yazi";
-  version = "0-unstable-2026-01-17";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "uhs-robert";
     repo = "recycle-bin.yazi";
-    rev = "fa687116c46a784e664ef96619b32abf51f29b06";
-    hash = "sha256-lpxTGWA15szM5VJ+qvV2+GTg7HXiZaZfyWyjeNMsTSM=";
+    tag = "v1.1.1";
+    hash = "sha256-ghmjM4jmXNC4+P2sl70UhI+8Vv5k3PZV7AwV7iBj1I4=";
   };
 
   meta = {
