From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/4]_yaziPlugins.mediainfo:_0-unstable-2026-09-08_?= =?utf-8?q?=E2=86=92_0-unstable-2026-11-29?=
Date: Mon, 07 Dec 2026 17:56:48 +0000
Message-ID: <598852.patch.eb207e166a0c@nixpkgs.nixlore.dev>
In-Reply-To: <598852@nixpkgs.nixlore.dev>
References: <598852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598852/commits/eb207e166a0c40e3420e77e0578f0e51ee0408bd
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/boydaihungst/mediainfo.yazi/compare/f1cec0b43a6b5904e1638ad050f044c4eb1383da...f6e4760845627a8d1b5d3d7d4d6e33bba61ace1c
---
 pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix b/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
index a8f1a8c9cb58..af7969b577dd 100644
--- a/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "mediainfo.yazi";
-  version = "0-unstable-2026-09-08";
+  version = "0-unstable-2026-11-29";
 
   src = fetchFromGitHub {
     owner = "boydaihungst";
     repo = "mediainfo.yazi";
-    rev = "f1cec0b43a6b5904e1638ad050f044c4eb1383da";
-    hash = "sha256-p+wfTgQ4Td7Q/AIzsECzijam3NcPXxEPrpnUnT/028E=";
+    rev = "f6e4760845627a8d1b5d3d7d4d6e33bba61ace1c";
+    hash = "sha256-npEHc35UEfySDwjC4ISiJ2OCxqbjhtTlunON9cz/ab8=";
   };
 
   meta = {
