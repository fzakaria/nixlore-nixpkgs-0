From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fbneo: 0-unstable-2025-07-18 -> 0-unstable-2025-07-24
Date: Sun, 27 Jul 2025 01:17:49 +0000
Message-ID: <428741.patch.fd6a3cbd9594@nixpkgs.nixlore.dev>
In-Reply-To: <428741@nixpkgs.nixlore.dev>
References: <428741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428741/commits/fd6a3cbd9594025f428df8894df2a538f3f0971c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/fbneo.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/fbneo.nix b/pkgs/applications/emulators/libretro/cores/fbneo.nix
index 1842612f23c4..bc9abb5316b0 100644
--- a/pkgs/applications/emulators/libretro/cores/fbneo.nix
+++ b/pkgs/applications/emulators/libretro/cores/fbneo.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "fbneo";
-  version = "0-unstable-2025-07-18";
+  version = "0-unstable-2025-07-24";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "fbneo";
-    rev = "9491dab32de7d70c51a3d9fec6e17d1ea7e52a3f";
-    hash = "sha256-x0gBSSjbM/neIwjA7qmi5gvSGmeyaRNmDs2z9awakXY=";
+    rev = "ae41c16e10a1996e71ac7dd9a5484b725b8d1a51";
+    hash = "sha256-mBlk4tjMd67dOw/+oYC0ly7u2Soqva4MxiODGXPjBrM=";
   };
 
   makefile = "Makefile";
