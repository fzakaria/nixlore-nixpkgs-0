From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.pcsx2: 0-unstable-2026-09-17 -> 0-unstable-2026-10-18
Date: Fri, 09 Oct 2026 04:01:52 +0000
Message-ID: <571977.patch.154358f6b33e@nixpkgs.nixlore.dev>
In-Reply-To: <571977@nixpkgs.nixlore.dev>
References: <571977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571977/commits/154358f6b33eebf26f36afe969d85550659bdcaf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/pcsx2.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix b/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
index 89326df46fdf..ab62aee32497 100644
--- a/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
@@ -11,13 +11,13 @@
 }:
 mkLibretroCore {
   core = "pcsx2";
-  version = "0-unstable-2026-09-17";
+  version = "0-unstable-2026-10-18";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "ps2";
-    rev = "20e014fc24f68b6ac2a479316197b5472440988a";
-    hash = "sha256-/TWrkMd9thMY5hFC+30JdgQmI8ZqrAcgXtazdQBCQ0Y=";
+    rev = "6664c60294ee05fe5e8c7645ab7da546dae78ed2";
+    hash = "sha256-c/VoDBYPh/8TxSNF3oxhOG9CE9ndVR27OuxaPfDD0Ow=";
     fetchSubmodules = true;
   };
 
