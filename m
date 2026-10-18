From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] llvmPackages_git: 24.0.0-unstable-2026-09-06 -> 24.0.0-unstable-2026-09-13
Date: Sun, 18 Oct 2026 18:35:49 +0000
Message-ID: <575702.patch.6ca51364fce7@nixpkgs.nixlore.dev>
In-Reply-To: <575702@nixpkgs.nixlore.dev>
References: <575702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575702/commits/6ca51364fce7cb60cc233f03136fc83ad54d739c
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3d881f8836475754bc54df966fb0108918ff0463)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 21f1171ffe6d..09802daee83f 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -29,9 +29,9 @@ let
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
     "23.1.0".officialRelease.sha256 = "sha256-Astfi1UDDcydyws3Q1sELqho/PxiNN/tvCtmCGj5FoE=";
     "24.0.0-git".gitRelease = {
-      rev = "c6fd19f0fe4eb4f9ddd978eb9a6dbc8039acc3dd";
-      rev-version = "24.0.0-unstable-2026-09-06";
-      sha256 = "sha256-FzuV15Z0lg7srqOdztKM5vS4YJY5kLZW0rKScb/VG3c=";
+      rev = "6d7e7fbafd8d010a3a4146b24e8cca2c8b7dc831";
+      rev-version = "24.0.0-unstable-2026-09-13";
+      sha256 = "sha256-gXrJdahLFbb2JwoFyZwfqGNFr2yMRP9/6m5VSjWa2L4=";
     };
   }
   // llvmVersions;
