From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.virtualjaguar: 0-unstable-2026-04-03 -> 0-unstable-2026-04-16
Date: Wed, 22 Apr 2026 06:24:43 +0000
Message-ID: <512270.patch.a39a8d1cb19f@nixpkgs.nixlore.dev>
In-Reply-To: <512270@nixpkgs.nixlore.dev>
References: <512270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512270/commits/a39a8d1cb19f1e31c8ae7ea0038c60b8f771d682
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/emulators/libretro/cores/virtualjaguar.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/virtualjaguar.nix b/pkgs/applications/emulators/libretro/cores/virtualjaguar.nix
index 0ce4cc4c0ab6..7bc2cfdb3387 100644
--- a/pkgs/applications/emulators/libretro/cores/virtualjaguar.nix
+++ b/pkgs/applications/emulators/libretro/cores/virtualjaguar.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "virtualjaguar";
-  version = "0-unstable-2026-04-03";
+  version = "0-unstable-2026-04-16";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "virtualjaguar-libretro";
-    rev = "68265f930f6120f8f05c1f71c9fc9e417dab0d28";
-    hash = "sha256-BWpOm0DECqTqbQ1FR9YgjxjsxU7LdB4MlYHzGatcrJk=";
+    rev = "dd44259f8dca0ba87068eb2264367c01e131c263";
+    hash = "sha256-prvUvHXOeSWG5BK4mHkkFVnq0xGc3pI09GDNJJvZfgs=";
   };
 
   makefile = "Makefile";
