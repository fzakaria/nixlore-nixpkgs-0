From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.vice-x128: 0-unstable-2025-07-14 -> 0-unstable-2025-07-19
Date: Sat, 26 Jul 2025 02:24:00 +0000
Message-ID: <428494.patch.142e47cda72c@nixpkgs.nixlore.dev>
In-Reply-To: <428494@nixpkgs.nixlore.dev>
References: <428494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428494/commits/142e47cda72cbfb77e7b5d003ba5a532b73a128c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/vice.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/vice.nix b/pkgs/applications/emulators/libretro/cores/vice.nix
index 9ccc5f2712f1..4083def845e7 100644
--- a/pkgs/applications/emulators/libretro/cores/vice.nix
+++ b/pkgs/applications/emulators/libretro/cores/vice.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "vice-${type}";
-  version = "0-unstable-2025-07-14";
+  version = "0-unstable-2025-07-19";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "vice-libretro";
-    rev = "f98f16ca1950b930d233cb0de24e181f0b7b5e14";
-    hash = "sha256-X58uKqtlm8dW1aexBuBF8PLVAcaGyhZjeLH3+dkeDns=";
+    rev = "d545628dfacc90c4124381f254c693ec92f6cb7e";
+    hash = "sha256-l3FLtD+MBP8hCikHlbNsoYt+8ASb2zW+K52/nRIpfCs=";
   };
 
   makefile = "Makefile";
