From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 22.0.0-unstable-2025-09-07 -> 22.0.0-unstable-2025-09-16
Date: Wed, 17 Sep 2025 19:10:54 +0000
Message-ID: <443833.patch.c9fc1e995f7f@nixpkgs.nixlore.dev>
In-Reply-To: <443833@nixpkgs.nixlore.dev>
References: <443833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443833/commits/c9fc1e995f7f1b665ae055775cb44e0010240c1d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e913d3fc49d1c53b7d70f8382d09bc5f3a548599)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index d9b1d52dbb0f..fefb254458e6 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -34,9 +34,9 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.0-rc1".officialRelease.sha256 = "sha256-EZMG3kNqGTvKSuvslbrtNnyqBCG5C2gN9Y2qHbiuh8Q=";
     "22.0.0-git".gitRelease = {
-      rev = "6fc32e93066c59a39b3c8c9be4e4f416653a917e";
-      rev-version = "22.0.0-unstable-2025-09-07";
-      sha256 = "sha256-CRveujx+4IwaNwopUInRbxdwnQb0bD60fzTfXpNZ3aE=";
+      rev = "c3fb2e1cee954338acb83955b157e0a2e82a4849";
+      rev-version = "22.0.0-unstable-2025-09-16";
+      sha256 = "sha256-jTRI71x395XnfT06cyYLp8x0Z79ttJmmmasa3LiK790=";
     };
   }
   // llvmVersions;
