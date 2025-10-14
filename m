From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mgba: 0-unstable-2025-07-24 -> 0-unstable-2025-10-13
Date: Tue, 14 Oct 2025 03:37:39 +0000
Message-ID: <451848.patch.dfc68ed8607f@nixpkgs.nixlore.dev>
In-Reply-To: <451848@nixpkgs.nixlore.dev>
References: <451848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451848/commits/dfc68ed8607fac82bd6a855eff2e7dcdd5ef1048
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/mgba.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/mgba.nix b/pkgs/applications/emulators/libretro/cores/mgba.nix
index 7717c5dcdb6c..35d0335d940d 100644
--- a/pkgs/applications/emulators/libretro/cores/mgba.nix
+++ b/pkgs/applications/emulators/libretro/cores/mgba.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mgba";
-  version = "0-unstable-2025-07-24";
+  version = "0-unstable-2025-10-13";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mgba";
-    rev = "affc86e4c07b6e1e8363e0bc1c5ffb813a2e32c9";
-    hash = "sha256-4nKghnpMI1LuKOKc0vSknTuq+bA0wpBux/a5mGCyev8=";
+    rev = "c758314a639aa0066e7b65a8341448181b73c804";
+    hash = "sha256-ev0vzLqZzOr5RW/jf07vXtBmYkcB2m+afADHFBH5zbQ=";
   };
 
   meta = {
