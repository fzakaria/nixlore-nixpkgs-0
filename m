From: "Tristan Ross" <rosscomputerguy@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 24.0.0-unstable-2026-11-08 -> 24.0.0-unstable-2026-11-22
Date: Mon, 30 Nov 2026 03:15:05 +0000
Message-ID: <595341.patch.aa35d6a4c81d@nixpkgs.nixlore.dev>
In-Reply-To: <595341@nixpkgs.nixlore.dev>
References: <595341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595341/commits/aa35d6a4c81dd440c3c4882e6f273508bbc09d3a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3fe1fa67d1337457752891542db6dd810ad2a6dd)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 73cd54084f46..78a4a8899602 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -29,9 +29,9 @@ let
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
     "23.1.6".officialRelease.sha256 = "sha256-zhZdCo2xbt9G9wKTsLsjDZcdA+zn+fi9ygd0hkNe3Rc=";
     "24.0.0-git".gitRelease = {
-      rev = "11a323dd8996abe17bee6ca085f7e44e9d318e9c";
-      rev-version = "24.0.0-unstable-2026-11-08";
-      sha256 = "sha256-bn6BmK2cDrUsbzIz8y40mcDROBZ8daPXi3C04oAqBQ0=";
+      rev = "90d1fabfcc3f99cb5438c260bafdfd5d4214c493";
+      rev-version = "24.0.0-unstable-2026-11-22";
+      sha256 = "sha256-9+aYO1Az9kjKBxpjcSDDTtICWR3jTAy9Y+kQi96DX2A=";
     };
   }
   // llvmVersions;
