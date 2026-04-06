From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.virtualjaguar: 0-unstable-2024-10-21 -> 0-unstable-2026-04-03
Date: Mon, 06 Apr 2026 09:03:34 +0000
Message-ID: <507216.patch.72eefe960b4c@nixpkgs.nixlore.dev>
In-Reply-To: <507216@nixpkgs.nixlore.dev>
References: <507216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507216/commits/72eefe960b4c038b33f4fbab9b9cfd67c30ba35a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/emulators/libretro/cores/virtualjaguar.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/virtualjaguar.nix b/pkgs/applications/emulators/libretro/cores/virtualjaguar.nix
index 60b3ac75dd67..0ce4cc4c0ab6 100644
--- a/pkgs/applications/emulators/libretro/cores/virtualjaguar.nix
+++ b/pkgs/applications/emulators/libretro/cores/virtualjaguar.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "virtualjaguar";
-  version = "0-unstable-2024-10-21";
+  version = "0-unstable-2026-04-03";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "virtualjaguar-libretro";
-    rev = "48096c1f6f8b98cfff048a5cb4e6a86686631072";
-    hash = "sha256-DLBQQARHqupGGQS8YznDSSMuxQliyt5apGA4Ku2jlYo=";
+    rev = "68265f930f6120f8f05c1f71c9fc9e417dab0d28";
+    hash = "sha256-BWpOm0DECqTqbQ1FR9YgjxjsxU7LdB4MlYHzGatcrJk=";
   };
 
   makefile = "Makefile";
