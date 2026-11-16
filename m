From: "Tristan Ross" <rosscomputerguy@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 24.0.0-unstable-2026-10-25 -> 24.0.0-unstable-2026-11-08
Date: Mon, 16 Nov 2026 02:45:07 +0000
Message-ID: <588858.patch.9cd5e88bb0be@nixpkgs.nixlore.dev>
In-Reply-To: <588858@nixpkgs.nixlore.dev>
References: <588858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588858/commits/9cd5e88bb0be24298d5641b75d337d9aab588aef
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d901c23646dc9d0d1e13174f45f4e2d72ed4f7b5)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 220fc1c1af55..ea37c9d5dcbc 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -29,9 +29,9 @@ let
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
     "23.1.0".officialRelease.sha256 = "sha256-Astfi1UDDcydyws3Q1sELqho/PxiNN/tvCtmCGj5FoE=";
     "24.0.0-git".gitRelease = {
-      rev = "60e80af877a7e9683eeea5e05f332767a76c0321";
-      rev-version = "24.0.0-unstable-2026-10-25";
-      sha256 = "sha256-xOalhDdwZvWZfscu2uULD+aSMzu5nDC2rQBjzlcVXak=";
+      rev = "11a323dd8996abe17bee6ca085f7e44e9d318e9c";
+      rev-version = "24.0.0-unstable-2026-11-08";
+      sha256 = "sha256-bn6BmK2cDrUsbzIz8y40mcDROBZ8daPXi3C04oAqBQ0=";
     };
   }
   // llvmVersions;
