From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] llvmPackages_git: 24.0.0-unstable-2026-09-13 -> 24.0.0-unstable-2026-09-20
Date: Sun, 18 Oct 2026 18:35:50 +0000
Message-ID: <575702.patch.e161fd033249@nixpkgs.nixlore.dev>
In-Reply-To: <575702@nixpkgs.nixlore.dev>
References: <575702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575702/commits/e161fd033249d1a1f039487010f1788ed67553b0
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 44a4253082f935750fdcda5917a028515ab9c2fc)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 09802daee83f..b35e79ef55a4 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -29,9 +29,9 @@ let
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
     "23.1.0".officialRelease.sha256 = "sha256-Astfi1UDDcydyws3Q1sELqho/PxiNN/tvCtmCGj5FoE=";
     "24.0.0-git".gitRelease = {
-      rev = "6d7e7fbafd8d010a3a4146b24e8cca2c8b7dc831";
-      rev-version = "24.0.0-unstable-2026-09-13";
-      sha256 = "sha256-gXrJdahLFbb2JwoFyZwfqGNFr2yMRP9/6m5VSjWa2L4=";
+      rev = "316d12deb7725d55f90c01b72799df18a7d71d81";
+      rev-version = "24.0.0-unstable-2026-09-20";
+      sha256 = "sha256-pmO1sZTiiQ8rx56RnltanWKFq4A/HevJJNar5cWEz0E=";
     };
   }
   // llvmVersions;
