From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_yaziPlugins.yafg:_0-unstable-2026-09-01_=E2=86=92_0?= =?utf-8?q?-unstable-2026-10-05?=
Date: Mon, 05 Oct 2026 09:14:40 +0000
Message-ID: <570446.patch.80ebf6ad5dd5@nixpkgs.nixlore.dev>
In-Reply-To: <570446@nixpkgs.nixlore.dev>
References: <570446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570446/commits/80ebf6ad5dd5ea81106ee398c7d542846a0fd6c2
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/XYenon/yafg.yazi/compare/bd03a32e7de7c718c966e21f800c23bd26b717cb...1202b2ca9ebb7bf537927ba07df1aa96ff532502
---
 pkgs/by-name/ya/yazi/plugins/yafg/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/yafg/default.nix b/pkgs/by-name/ya/yazi/plugins/yafg/default.nix
index 4a049a9f3d11..0b09986c109c 100644
--- a/pkgs/by-name/ya/yazi/plugins/yafg/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/yafg/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "yafg.yazi";
-  version = "0-unstable-2026-09-01";
+  version = "0-unstable-2026-10-05";
 
   src = fetchFromGitHub {
     owner = "XYenon";
     repo = "yafg.yazi";
-    rev = "bd03a32e7de7c718c966e21f800c23bd26b717cb";
-    hash = "sha256-8LKyY0GpvcOlWavcaWKfvh/nQzcHMrnLeoStRGHCXrk=";
+    rev = "1202b2ca9ebb7bf537927ba07df1aa96ff532502";
+    hash = "sha256-CsJuHn4L6rhsrTKFzIuQWtDp0uj+kUsCri1UogMA2n0=";
   };
 
   meta = {
