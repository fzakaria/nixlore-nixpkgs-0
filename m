From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 23.0.0-unstable-2026-05-03 -> 23.0.0-unstable-2026-05-10
Date: Mon, 11 May 2026 04:29:57 +0000
Message-ID: <518926.patch.7073f2042e0a@nixpkgs.nixlore.dev>
In-Reply-To: <518926@nixpkgs.nixlore.dev>
References: <518926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518926/commits/7073f2042e0ab761897c4dd127cb739e17f81763
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 3dcc77a981bc..c4157e9d66fe 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -28,9 +28,9 @@ let
     "21.1.8".officialRelease.sha256 = "sha256-pgd8g9Yfvp7abjCCKSmIn1smAROjqtfZaJkaUkBSKW0=";
     "22.1.5".officialRelease.sha256 = "sha256-eunfMOH+HVpefZJ+CG7hXDoM+pi6iYvHpD3DoSAsjoE=";
     "23.0.0-git".gitRelease = {
-      rev = "cd6119c00b461c36139f1f4a0ca1653a6ab2a32b";
-      rev-version = "23.0.0-unstable-2026-05-03";
-      sha256 = "sha256-sK6G7GFetfHpu2QcYWfEo/PEwQ0pKxKp63E87X8zjiw=";
+      rev = "084a5acf5a076aa32c04cbcdca25c27fc75d8e6d";
+      rev-version = "23.0.0-unstable-2026-05-10";
+      sha256 = "sha256-xSyanVzsHokSrxhixUW3ovREeojTX7pedlBoaFpbtXQ=";
     };
   }
   // llvmVersions;
