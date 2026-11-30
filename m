From: "Tristan Ross" <rosscomputerguy@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 24.0.0-unstable-2026-11-08 -> 24.0.0-unstable-2026-11-22
Date: Mon, 30 Nov 2026 03:15:18 +0000
Message-ID: <595344.patch.5386f1838a91@nixpkgs.nixlore.dev>
In-Reply-To: <595344@nixpkgs.nixlore.dev>
References: <595344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595344/commits/5386f1838a91a3293312ea94a0762f0d74a9fef9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3fe1fa67d1337457752891542db6dd810ad2a6dd)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index d79c4991ea83..c19a3e558b64 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -29,9 +29,9 @@ let
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
     "23.1.5".officialRelease.sha256 = "sha256-CeCwHrT0xHr4aL+X57yYAETIkcZIoNRFXj/gF0Qkpc8=";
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
