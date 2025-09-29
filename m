From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 22.0.0-unstable-2025-09-21 -> 22.0.0-unstable-2025-09-28
Date: Mon, 29 Sep 2025 07:28:00 +0000
Message-ID: <447098.patch.d88bee41dbec@nixpkgs.nixlore.dev>
In-Reply-To: <447098@nixpkgs.nixlore.dev>
References: <447098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447098/commits/d88bee41dbec574b3c2bf97de37371d90f96475d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0ca757481db80a2435e4f63f279e18dddd1ea9ba)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 79953d49fedb..a483dfc935e8 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -34,9 +34,9 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.0-rc1".officialRelease.sha256 = "sha256-EZMG3kNqGTvKSuvslbrtNnyqBCG5C2gN9Y2qHbiuh8Q=";
     "22.0.0-git".gitRelease = {
-      rev = "e396dab01f3da49df16c710d105a409973df5a03";
-      rev-version = "22.0.0-unstable-2025-09-21";
-      sha256 = "sha256-pYu/IVFvptxbtMo5GQePPKFlFnD/7FA13uzSuJWq3dc=";
+      rev = "cac0635ee9e947b5f90130df2f471aa4b722e04b";
+      rev-version = "22.0.0-unstable-2025-09-28";
+      sha256 = "sha256-wOhLGRYbkJOM6uglKXWZ7/94w/Fi3K2tlyPWdOVsCvM=";
     };
   }
   // llvmVersions;
