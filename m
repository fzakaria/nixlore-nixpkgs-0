From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.pcsx2: 0-unstable-2026-07-20 -> 0-unstable-2026-08-18
Date: Fri, 31 Jul 2026 20:30:16 +0000
Message-ID: <547890.patch.69c7f7ad5e7e@nixpkgs.nixlore.dev>
In-Reply-To: <547890@nixpkgs.nixlore.dev>
References: <547890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547890/commits/69c7f7ad5e7ee7f4233f28fe393cc2f8ebaaedb3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/pcsx2.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/pcsx2.nix b/pkgs/applications/emulators/libretro/cores/pcsx2.nix
index 66078f17214a..59cad62e19ad 100644
--- a/pkgs/applications/emulators/libretro/cores/pcsx2.nix
+++ b/pkgs/applications/emulators/libretro/cores/pcsx2.nix
@@ -11,13 +11,13 @@
 }:
 mkLibretroCore {
   core = "pcsx2";
-  version = "0-unstable-2026-07-20";
+  version = "0-unstable-2026-08-18";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "ps2";
-    rev = "43129ad5ccbde21b022dd3b3fad1862f72a109bf";
-    hash = "sha256-frS44hQeMAgNMEJ5xzmt4fUpx5om5csUsE4qe4kZBao=";
+    rev = "e1c5aad3ad3801d71dfb7632b9a676da1d4a133a";
+    hash = "sha256-6qKyUEQMbUQAX3az6DhEq+HeLgHDoboXkKQRbQBbU0U=";
     fetchSubmodules = true;
   };
 
