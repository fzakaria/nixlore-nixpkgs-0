From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/27] rocmPackages.rocprofiler: remove unneeded git, systemd deps
Date: Sun, 21 Sep 2025 05:21:43 +0000
Message-ID: <444860.patch.51082408812d@nixpkgs.nixlore.dev>
In-Reply-To: <444860@nixpkgs.nixlore.dev>
References: <444860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444860/commits/51082408812d7f56091e958ccbf6e4c546f6c008
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/rocprofiler/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/rocprofiler/default.nix b/pkgs/development/rocm-modules/6/rocprofiler/default.nix
index 341aae4d1e95..9564dbd3675f 100644
--- a/pkgs/development/rocm-modules/6/rocprofiler/default.nix
+++ b/pkgs/development/rocm-modules/6/rocprofiler/default.nix
@@ -18,9 +18,7 @@
   libxml2,
   elfutils,
   mpi,
-  systemd,
   gtest,
-  git,
   python3Packages,
   gpuTargets ? clr.gpuTargets,
 }:
@@ -59,7 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     clang
     clr
-    git
     python3Packages.lxml
     python3Packages.cppheaderparser
     python3Packages.pyyaml
@@ -73,7 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     elfutils
     mpi
-    systemd
     gtest
     aqlprofile
   ];
