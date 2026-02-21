From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-vb: 0-unstable-2024-10-21 -> 0-unstable-2026-02-19
Date: Sat, 21 Feb 2026 05:18:48 +0000
Message-ID: <492670.patch.86ca5a017fbf@nixpkgs.nixlore.dev>
In-Reply-To: <492670@nixpkgs.nixlore.dev>
References: <492670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492670/commits/86ca5a017fbfcb5c16e6a719a992d51dbe7859ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/beetle-vb.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/beetle-vb.nix b/pkgs/applications/emulators/libretro/cores/beetle-vb.nix
index e6af3a42ae21..b67a2d2bee05 100644
--- a/pkgs/applications/emulators/libretro/cores/beetle-vb.nix
+++ b/pkgs/applications/emulators/libretro/cores/beetle-vb.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-vb";
-  version = "0-unstable-2024-10-21";
+  version = "0-unstable-2026-02-19";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-vb-libretro";
-    rev = "8f837ebc077afdd6652efb2827fd8308a07113ca";
-    hash = "sha256-eAnBubNhj78G4r8OHVqwFXGOSA9wEYI6ZwNyiwDW8W8=";
+    rev = "65debc7c4c7b85e2fd988d2be53496c2cf0b5f44";
+    hash = "sha256-9LIGNbF0TuWm07TkTsRX8i7cBtJrOfSgBa8swKHddPQ=";
   };
 
   makefile = "Makefile";
