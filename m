From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_yaziPlugins.clipboard:_0-unstable-2026-05-20_?= =?utf-8?q?=E2=86=92_0-unstable-2026-05-22?=
Date: Sun, 24 May 2026 14:37:57 +0000
Message-ID: <523634.patch.cfe0e5240506@nixpkgs.nixlore.dev>
In-Reply-To: <523634@nixpkgs.nixlore.dev>
References: <523634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523634/commits/cfe0e5240506582bde240350ff11827f1a532cf8
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/XYenon/clipboard.yazi/compare/a125df07ba69c893df0e22592e55c1130ce16fe4...0ac03203a88a6ca85539378fbb1b73b75fe8521e
---
 pkgs/by-name/ya/yazi/plugins/clipboard/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/clipboard/default.nix b/pkgs/by-name/ya/yazi/plugins/clipboard/default.nix
index 8b67653f1ed8..5d65b9642326 100644
--- a/pkgs/by-name/ya/yazi/plugins/clipboard/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/clipboard/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "clipboard.yazi";
-  version = "0-unstable-2026-05-20";
+  version = "0-unstable-2026-05-22";
 
   src = fetchFromGitHub {
     owner = "XYenon";
     repo = "clipboard.yazi";
-    rev = "a125df07ba69c893df0e22592e55c1130ce16fe4";
-    hash = "sha256-Q+8MGfeP7reX3nDl5V/HFxRYIayPKEQT5w0b+n73b5k=";
+    rev = "0ac03203a88a6ca85539378fbb1b73b75fe8521e";
+    hash = "sha256-Ug0lEL+lR3xH1ps4fNljbs2DyExz0P5M2waWR9XTcEQ=";
   };
 
   meta = {
