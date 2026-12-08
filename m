From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.pcsx-rearmed: 0-unstable-2026-11-27 -> 0-unstable-2026-12-07
Date: Tue, 08 Dec 2026 20:01:29 +0000
Message-ID: <599556.patch.9fa04d341e34@nixpkgs.nixlore.dev>
In-Reply-To: <599556@nixpkgs.nixlore.dev>
References: <599556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599556/commits/9fa04d341e349075335ac8111e5a5b8053ddadda
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix b/pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix
index 83da9d05629d..6755e8f63039 100644
--- a/pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "pcsx-rearmed";
-  version = "0-unstable-2026-11-27";
+  version = "0-unstable-2026-12-07";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "pcsx_rearmed";
-    rev = "69dbebafa1bd71e873a054c1751636907044f0fe";
-    hash = "sha256-bGQuOwfADvTYG88bs3QmuOOZXTv3AsOjH0byDCoD6g4=";
+    rev = "739260736b4d6ab22921ffd2391762476199c434";
+    hash = "sha256-DpFhtBsfxxvp8DG5cWqiEeETJbiYOqXJ9ehP/FFj0Cg=";
   };
 
   dontConfigure = true;
