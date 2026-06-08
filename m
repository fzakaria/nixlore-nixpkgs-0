From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.pcsx2: 0-unstable-2026-05-30 -> 0-unstable-2026-06-01
Date: Mon, 08 Jun 2026 08:03:07 +0000
Message-ID: <529424.patch.1a063e5a092b@nixpkgs.nixlore.dev>
In-Reply-To: <529424@nixpkgs.nixlore.dev>
References: <529424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529424/commits/1a063e5a092bb09f7917336fd5ff67375efa2a1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/pcsx2.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/pcsx2.nix b/pkgs/applications/emulators/libretro/cores/pcsx2.nix
index 557ebbfe239b..3524cf6d25b7 100644
--- a/pkgs/applications/emulators/libretro/cores/pcsx2.nix
+++ b/pkgs/applications/emulators/libretro/cores/pcsx2.nix
@@ -11,13 +11,13 @@
 }:
 mkLibretroCore {
   core = "pcsx2";
-  version = "0-unstable-2026-05-30";
+  version = "0-unstable-2026-06-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "ps2";
-    rev = "a1b104679bcf6a6cf943f1e9daee0e98515944c2";
-    hash = "sha256-NmVjqct6DaYdeAt/aMoHg0t5rs1k8srZ9JW6H5bGw5Y=";
+    rev = "65e8afb9e9ca0a3f3af32d9b35d7d8537cd3cbc1";
+    hash = "sha256-H6lZLLO1+ir+vPchq3XGHKsepmYLbohQFvoA0+yiQo0=";
     fetchSubmodules = true;
   };
 
