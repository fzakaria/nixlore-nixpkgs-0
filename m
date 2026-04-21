From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/57] libretro.beetle-supergrafx: 0-unstable-2026-03-31 -> 0-unstable-2026-04-20
Date: Tue, 21 Apr 2026 08:55:46 +0000
Message-ID: <512029.patch.b60cacf51d6e@nixpkgs.nixlore.dev>
In-Reply-To: <512029@nixpkgs.nixlore.dev>
References: <512029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512029/commits/b60cacf51d6e17bea54475c9fec4505ac65ad2e8
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/libretro/cores/beetle-supergrafx.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/beetle-supergrafx.nix b/pkgs/applications/emulators/libretro/cores/beetle-supergrafx.nix
index 8706008055ad..bb788174d48e 100644
--- a/pkgs/applications/emulators/libretro/cores/beetle-supergrafx.nix
+++ b/pkgs/applications/emulators/libretro/cores/beetle-supergrafx.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-supergrafx";
-  version = "0-unstable-2026-03-31";
+  version = "0-unstable-2026-04-20";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-supergrafx-libretro";
-    rev = "3442f442b112ccf869791600661438804f1dfc51";
-    hash = "sha256-5MJ9IxIL2PX0vxZTSCcAHjxacK5BQZ+Dj5tSxiW+2x8=";
+    rev = "3c6fcd3deded54ebecd69408f108407ac03d11b5";
+    hash = "sha256-VO8Bn67n3D9fxbbTxwbf9iKLDueIi98zIso1qMQcrMI=";
   };
 
   makefile = "Makefile";
