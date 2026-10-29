From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages_git: 24.0.0-unstable-2026-10-11 -> 24.0.0-unstable-2026-10-18
Date: Thu, 29 Oct 2026 00:03:08 +0000
Message-ID: <580306.patch.fbc36276127d@nixpkgs.nixlore.dev>
In-Reply-To: <580306@nixpkgs.nixlore.dev>
References: <580306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580306/commits/fbc36276127d15a5a5e90b6b39188a3891afc9ee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit df63b7ce7906ed9773071cb503c1f652dbf61ed4)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 415db8598eb5..cdc2b926f49c 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -29,9 +29,9 @@ let
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
     "23.1.0".officialRelease.sha256 = "sha256-Astfi1UDDcydyws3Q1sELqho/PxiNN/tvCtmCGj5FoE=";
     "24.0.0-git".gitRelease = {
-      rev = "43e3e437b89ff9c3c9ba37f26e8e43a639555d7c";
-      rev-version = "24.0.0-unstable-2026-10-11";
-      sha256 = "sha256-+nU61TPxynxa3C5lrjQ60Kys9LqQ0rM1Y23r6qG6AlM=";
+      rev = "5ca62fdee645ec253263e41a45fe626c6b66be22";
+      rev-version = "24.0.0-unstable-2026-10-18";
+      sha256 = "sha256-6Y+9oliib4BM3i7eq00c+xFeKG7c4193XcN+bzBinEU=";
     };
   }
   // llvmVersions;
