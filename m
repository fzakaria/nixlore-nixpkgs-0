From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] llvmPackages_git: 24.0.0-unstable-2026-09-20 -> 24.0.0-unstable-2026-10-11
Date: Sun, 18 Oct 2026 18:35:51 +0000
Message-ID: <575702.patch.cacfb810da63@nixpkgs.nixlore.dev>
In-Reply-To: <575702@nixpkgs.nixlore.dev>
References: <575702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575702/commits/cacfb810da632cd8d18b0a092e734c54a027b90f
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b1f003b7ff92cf79ce4fef56fca6a4057cab2e3b)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index b35e79ef55a4..415db8598eb5 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -29,9 +29,9 @@ let
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
     "23.1.0".officialRelease.sha256 = "sha256-Astfi1UDDcydyws3Q1sELqho/PxiNN/tvCtmCGj5FoE=";
     "24.0.0-git".gitRelease = {
-      rev = "316d12deb7725d55f90c01b72799df18a7d71d81";
-      rev-version = "24.0.0-unstable-2026-09-20";
-      sha256 = "sha256-pmO1sZTiiQ8rx56RnltanWKFq4A/HevJJNar5cWEz0E=";
+      rev = "43e3e437b89ff9c3c9ba37f26e8e43a639555d7c";
+      rev-version = "24.0.0-unstable-2026-10-11";
+      sha256 = "sha256-+nU61TPxynxa3C5lrjQ60Kys9LqQ0rM1Y23r6qG6AlM=";
     };
   }
   // llvmVersions;
