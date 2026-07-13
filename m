From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 23.0.0-unstable-2026-07-05 -> 23.0.0-unstable-2026-07-12
Date: Mon, 13 Jul 2026 10:26:55 +0000
Message-ID: <541380.patch.e03643dc84b6@nixpkgs.nixlore.dev>
In-Reply-To: <541380@nixpkgs.nixlore.dev>
References: <541380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541380/commits/e03643dc84b6080948fb1d0225a26a0f2e762f6c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 94ed25df38e7cd7ba51a518476ea42b019b302d5)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index fa6e7f0778ee..28742b65cd72 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -28,9 +28,9 @@ let
     "21.1.8".officialRelease.sha256 = "sha256-pgd8g9Yfvp7abjCCKSmIn1smAROjqtfZaJkaUkBSKW0=";
     "22.1.5".officialRelease.sha256 = "sha256-eunfMOH+HVpefZJ+CG7hXDoM+pi6iYvHpD3DoSAsjoE=";
     "23.0.0-git".gitRelease = {
-      rev = "319c1f1c1132e54a2135ffe1d7c58ed7e47b5e51";
-      rev-version = "23.0.0-unstable-2026-07-05";
-      sha256 = "sha256-FM2a7MGnxE+gj4nz6sKOu+107jt9hVMUhCFVgqNyXCs=";
+      rev = "7d24dfa5f29e1794e452aadaa27f994f15568763";
+      rev-version = "23.0.0-unstable-2026-07-12";
+      sha256 = "sha256-mHiwOqEvqXyG6OoiVLRrhzb2MK7FqjQm9ez329ngbYw=";
     };
   }
   // llvmVersions;
