From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages_git: 24.0.0-unstable-2026-10-11 -> 24.0.0-unstable-2026-10-18
Date: Sun, 18 Oct 2026 18:32:58 +0000
Message-ID: <575700.patch.df63b7ce7906@nixpkgs.nixlore.dev>
In-Reply-To: <575700@nixpkgs.nixlore.dev>
References: <575700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575700/commits/df63b7ce7906ed9773071cb503c1f652dbf61ed4
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 63668ea71b14..4b08f5ca020a 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -29,9 +29,9 @@ let
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
     "23.1.3".officialRelease.sha256 = "sha256-+e5YvYEbCvvEQbLVIQP5hwPp4tEk6EB270bSEMKv0t4=";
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
