From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] llvmPackages_git: 23.0.0-unstable-2026-07-12 -> 23.1.0-rc1
Date: Mon, 03 Aug 2026 03:39:34 +0000
Message-ID: <548663.patch.0db3e7324d85@nixpkgs.nixlore.dev>
In-Reply-To: <548663@nixpkgs.nixlore.dev>
References: <548663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548663/commits/0db3e7324d857358708eee8bc5e26b839fe84760
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 90c2cdecb05a2e44bcd91901b9823ac05bbf8008)
---
 pkgs/development/compilers/llvm/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 28742b65cd72..e82f9bd7accc 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -27,10 +27,10 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.8".officialRelease.sha256 = "sha256-pgd8g9Yfvp7abjCCKSmIn1smAROjqtfZaJkaUkBSKW0=";
     "22.1.5".officialRelease.sha256 = "sha256-eunfMOH+HVpefZJ+CG7hXDoM+pi6iYvHpD3DoSAsjoE=";
-    "23.0.0-git".gitRelease = {
-      rev = "7d24dfa5f29e1794e452aadaa27f994f15568763";
-      rev-version = "23.0.0-unstable-2026-07-12";
-      sha256 = "sha256-mHiwOqEvqXyG6OoiVLRrhzb2MK7FqjQm9ez329ngbYw=";
+    "23.1.0-rc1".gitRelease = {
+      rev = "acdf320b78fcf075ddcf660b51cf18d5c0af755b";
+      rev-version = "23.1.0-rc1";
+      sha256 = "sha256-kSfy7IRgF/2HX5Fr3OS5LTXx7xm/iUx7tWb27e4wO+s=";
     };
   }
   // llvmVersions;
