From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.pcsx-rearmed: 0-unstable-2026-10-29 -> 0-unstable-2026-11-27
Date: Sun, 29 Nov 2026 02:15:54 +0000
Message-ID: <594845.patch.a5a53a5b0d9a@nixpkgs.nixlore.dev>
In-Reply-To: <594845@nixpkgs.nixlore.dev>
References: <594845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594845/commits/a5a53a5b0d9ac80da8612b96b36984b393948698
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix b/pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix
index 48703c09ad4a..83da9d05629d 100644
--- a/pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "pcsx-rearmed";
-  version = "0-unstable-2026-10-29";
+  version = "0-unstable-2026-11-27";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "pcsx_rearmed";
-    rev = "7b0e8f8fadfbce3d170d195b9d9eecaabfa08c8e";
-    hash = "sha256-unFJ9NjwOT6I4R2htnKIEkIV4HtdCoYtuj5te806D4Y=";
+    rev = "69dbebafa1bd71e873a054c1751636907044f0fe";
+    hash = "sha256-bGQuOwfADvTYG88bs3QmuOOZXTv3AsOjH0byDCoD6g4=";
   };
 
   dontConfigure = true;
