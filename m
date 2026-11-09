From: "Tristan Ross" <rosscomputerguy@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 24.0.0-unstable-2026-10-25 -> 24.0.0-unstable-2026-11-08
Date: Mon, 09 Nov 2026 02:46:28 +0000
Message-ID: <585235.patch.d901c23646dc@nixpkgs.nixlore.dev>
In-Reply-To: <585235@nixpkgs.nixlore.dev>
References: <585235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585235/commits/d901c23646dc9d0d1e13174f45f4e2d72ed4f7b5
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 7dc048be6dd7..413059c57ba0 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -29,9 +29,9 @@ let
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
     "23.1.3".officialRelease.sha256 = "sha256-+e5YvYEbCvvEQbLVIQP5hwPp4tEk6EB270bSEMKv0t4=";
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
