From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.freeintv: 0-unstable-2026-02-24 -> 0-unstable-2026-03-31
Date: Tue, 07 Apr 2026 07:40:42 +0000
Message-ID: <507511.patch.cffa81975f33@nixpkgs.nixlore.dev>
In-Reply-To: <507511@nixpkgs.nixlore.dev>
References: <507511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507511/commits/cffa81975f3326538c5ed2fc934eab73e812fc9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/freeintv.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/freeintv.nix b/pkgs/applications/emulators/libretro/cores/freeintv.nix
index ad091224dae7..6a71fc1581a6 100644
--- a/pkgs/applications/emulators/libretro/cores/freeintv.nix
+++ b/pkgs/applications/emulators/libretro/cores/freeintv.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "freeintv";
-  version = "0-unstable-2026-02-24";
+  version = "0-unstable-2026-03-31";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "freeintv";
-    rev = "0e0e58503386304c5e7ac860c135583bc52e2e49";
-    hash = "sha256-uRkLF3LSiAMV/k8R8PuE0QZUnc1YEYe0rmccQz6H43A=";
+    rev = "9b66d2b3c3406659b2fdfaade7a80f3e62772815";
+    hash = "sha256-rJatbYyrS9vkGT8+jty80rPkcGGCV9enW5L40NeFwlE=";
   };
 
   makefile = "Makefile";
