From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.nxengine: 0-unstable-2026-03-31 -> 0-unstable-2026-04-09
Date: Thu, 16 Apr 2026 09:58:31 +0000
Message-ID: <510544.patch.61fd72711dec@nixpkgs.nixlore.dev>
In-Reply-To: <510544@nixpkgs.nixlore.dev>
References: <510544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510544/commits/61fd72711dec8261038f1c7e574cb7e3a91eeb2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/nxengine.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/nxengine.nix b/pkgs/applications/emulators/libretro/cores/nxengine.nix
index 8067ac6f1f07..d35837fca6fd 100644
--- a/pkgs/applications/emulators/libretro/cores/nxengine.nix
+++ b/pkgs/applications/emulators/libretro/cores/nxengine.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "nxengine";
-  version = "0-unstable-2026-03-31";
+  version = "0-unstable-2026-04-09";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "nxengine-libretro";
-    rev = "990bdaacd6ed9db735ea625c948252d0b8a2100a";
-    hash = "sha256-41f2iHQi3gwla1gM2/rFvzTKhSIrJqYLZN+5f9Ylu7A=";
+    rev = "a1c45fd4d045333f4ea523e556469b545be82b0a";
+    hash = "sha256-v7mUr4GeNc/bOe4gQvtPns4/uLA+r7UFGavDdtBNj6E=";
   };
 
   makefile = "Makefile";
