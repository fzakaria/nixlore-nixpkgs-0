From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-lynx: 0-unstable-2026-03-31 -> 0-unstable-2026-04-20
Date: Mon, 27 Apr 2026 22:01:34 +0000
Message-ID: <514222.patch.a80b6a5dd140@nixpkgs.nixlore.dev>
In-Reply-To: <514222@nixpkgs.nixlore.dev>
References: <514222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514222/commits/a80b6a5dd1407cc7ff7e7b8fb1c554b8a7b785e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/beetle-lynx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/beetle-lynx.nix b/pkgs/applications/emulators/libretro/cores/beetle-lynx.nix
index b76bb0deadbf..ba8b97d555d2 100644
--- a/pkgs/applications/emulators/libretro/cores/beetle-lynx.nix
+++ b/pkgs/applications/emulators/libretro/cores/beetle-lynx.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-lynx";
-  version = "0-unstable-2026-03-31";
+  version = "0-unstable-2026-04-20";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-lynx-libretro";
-    rev = "40226b7b4fdd2604aa817fb7ded895b665282e25";
-    hash = "sha256-HjqNFfx4e1+DPq05Ii3scNocMn2FLA/LcI1vfT3TUes=";
+    rev = "fcdefcfb3c11d6d2e71be076a5d3df2e88ab73ed";
+    hash = "sha256-yucZWgJiqlfsgd/gQSPxSdZjt+9UfJe1Jq4vMLypDhg=";
   };
 
   makefile = "Makefile";
