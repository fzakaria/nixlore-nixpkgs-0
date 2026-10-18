From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] llvmPackages_git: 24.0.0-unstable-2026-08-30 -> 24.0.0-unstable-2026-09-06
Date: Sun, 18 Oct 2026 18:35:48 +0000
Message-ID: <575702.patch.a9836514e853@nixpkgs.nixlore.dev>
In-Reply-To: <575702@nixpkgs.nixlore.dev>
References: <575702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575702/commits/a9836514e8533b19b1fa92562e8a2380e263e3e8
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0ae4f2c3528563279db6cdf3d7c6fa7f92b6672d)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 4061216f3cb7..21f1171ffe6d 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -29,9 +29,9 @@ let
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
     "23.1.0".officialRelease.sha256 = "sha256-Astfi1UDDcydyws3Q1sELqho/PxiNN/tvCtmCGj5FoE=";
     "24.0.0-git".gitRelease = {
-      rev = "b37a8a70cc98915d157cac2f049e9f46d6da8fe5";
-      rev-version = "24.0.0-unstable-2026-08-30";
-      sha256 = "sha256-V5CD9L9ParldV8cnxPX2HuFNv1tpL4EZy1pAqK82BL4=";
+      rev = "c6fd19f0fe4eb4f9ddd978eb9a6dbc8039acc3dd";
+      rev-version = "24.0.0-unstable-2026-09-06";
+      sha256 = "sha256-FzuV15Z0lg7srqOdztKM5vS4YJY5kLZW0rKScb/VG3c=";
     };
   }
   // llvmVersions;
