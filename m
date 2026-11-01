From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.pcsx2: 0-unstable-2026-10-18 -> 0-unstable-2026-11-01
Date: Sun, 01 Nov 2026 22:36:32 +0000
Message-ID: <581980.patch.98ac60dbc665@nixpkgs.nixlore.dev>
In-Reply-To: <581980@nixpkgs.nixlore.dev>
References: <581980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581980/commits/98ac60dbc6653777dbe373c36cadbb4deb49515b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/pcsx2.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix b/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
index ab62aee32497..c54dfc981ff4 100644
--- a/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
@@ -11,13 +11,13 @@
 }:
 mkLibretroCore {
   core = "pcsx2";
-  version = "0-unstable-2026-10-18";
+  version = "0-unstable-2026-11-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "ps2";
-    rev = "6664c60294ee05fe5e8c7645ab7da546dae78ed2";
-    hash = "sha256-c/VoDBYPh/8TxSNF3oxhOG9CE9ndVR27OuxaPfDD0Ow=";
+    rev = "c906441de16dea5050c3be585dc31f9044a4b747";
+    hash = "sha256-GDqoFVRtdVqACYyN0jkl+fCRfXu6nrHSzKy6GahDIy4=";
     fetchSubmodules = true;
   };
 
