From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mgba: 0-unstable-2025-10-13 -> 0-unstable-2026-03-30
Date: Wed, 01 Apr 2026 22:57:09 +0000
Message-ID: <505845.patch.3016a9e62461@nixpkgs.nixlore.dev>
In-Reply-To: <505845@nixpkgs.nixlore.dev>
References: <505845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505845/commits/3016a9e624619ce39f7c9c6120291dbe78d3845d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/mgba.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/mgba.nix b/pkgs/applications/emulators/libretro/cores/mgba.nix
index 35d0335d940d..c0de852de2a2 100644
--- a/pkgs/applications/emulators/libretro/cores/mgba.nix
+++ b/pkgs/applications/emulators/libretro/cores/mgba.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mgba";
-  version = "0-unstable-2025-10-13";
+  version = "0-unstable-2026-03-30";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mgba";
-    rev = "c758314a639aa0066e7b65a8341448181b73c804";
-    hash = "sha256-ev0vzLqZzOr5RW/jf07vXtBmYkcB2m+afADHFBH5zbQ=";
+    rev = "6ab29fed1b5139f19ac98c523fd4a6a7f0b30e38";
+    hash = "sha256-6cCd2tuj2kXTL1w0DUPodaLU0ivNjPyKGytgxrjlwb0=";
   };
 
   meta = {
