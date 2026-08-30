From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-gba: 0-unstable-2026-04-20 -> 0-unstable-2026-08-23
Date: Sun, 30 Aug 2026 09:01:42 +0000
Message-ID: <557940.patch.274d768fe424@nixpkgs.nixlore.dev>
In-Reply-To: <557940@nixpkgs.nixlore.dev>
References: <557940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557940/commits/274d768fe4247f30f280df8828764c2fecd459be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/beetle-gba.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/beetle-gba.nix b/pkgs/applications/emulators/libretro/cores/beetle-gba.nix
index c623e7702342..ce84a45b74d4 100644
--- a/pkgs/applications/emulators/libretro/cores/beetle-gba.nix
+++ b/pkgs/applications/emulators/libretro/cores/beetle-gba.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-gba";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-08-23";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-gba-libretro";
-    rev = "145d4884ad246e3c16765f6d69decb2a4359b6ae";
-    hash = "sha256-4LRMPsPrYvdTJGcbbS3ZyimrWKxZSU+bP0SxUMLkYgE=";
+    rev = "bb9edd1d611f245cd5aeb0b39986f2ecf6ec843f";
+    hash = "sha256-E8DTXn+1ar7LwLwLUZqonmaYieX3BGfhjgxGFOz8F44=";
   };
 
   makefile = "Makefile";
