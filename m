From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fbneo: 0-unstable-2025-11-06 -> 0-unstable-2025-11-16
Date: Sun, 16 Nov 2025 10:17:11 +0000
Message-ID: <462180.patch.dbfac99d32e6@nixpkgs.nixlore.dev>
In-Reply-To: <462180@nixpkgs.nixlore.dev>
References: <462180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462180/commits/dbfac99d32e6ad0ddc85b86172796d2a5620ca1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/fbneo.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/fbneo.nix b/pkgs/applications/emulators/libretro/cores/fbneo.nix
index f60fe55951f4..b5e600d81a16 100644
--- a/pkgs/applications/emulators/libretro/cores/fbneo.nix
+++ b/pkgs/applications/emulators/libretro/cores/fbneo.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "fbneo";
-  version = "0-unstable-2025-11-06";
+  version = "0-unstable-2025-11-16";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "fbneo";
-    rev = "7759881be43b5f1711c95a2a80aa8987a98fbb99";
-    hash = "sha256-vYHWJV5xRACjdllmeg/3tr2WgI4QcWtuhKJhEwGIGD0=";
+    rev = "79fa66dde4caea81b51910b7ea907951651e5fea";
+    hash = "sha256-MBMxuRdgafar5zdlYLnIoIalBzuK3XS0FwuyllOab18=";
   };
 
   makefile = "Makefile";
