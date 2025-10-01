From: "Nova Hahn" <mail@novahahn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] todds: tbb_2021 -> tbb_2022_0
Date: Wed, 01 Oct 2025 11:29:06 +0000
Message-ID: <447705.patch.16daff1ea8e1@nixpkgs.nixlore.dev>
In-Reply-To: <447705@nixpkgs.nixlore.dev>
References: <447705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447705/commits/16daff1ea8e1fde5b5763c7b938dc96da2d25aab
X-GitHub-Login: novahahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything that built with `tbb_2021` builds successfully with
`tbb_2022` on `aarch64-linux`, and `tbb_2022` no longer causes crashes
on Darwin.

See commit 052b3cf0e2137e7f18fb9bc671ae7681abd4efc9 on master.

Not-cherry-picked-because: commit on master is treewide, pkg name changed on unstable
---
 pkgs/by-name/to/todds/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/todds/package.nix b/pkgs/by-name/to/todds/package.nix
index f6d0a9baca64..fb41d4597e49 100644
--- a/pkgs/by-name/to/todds/package.nix
+++ b/pkgs/by-name/to/todds/package.nix
@@ -9,7 +9,7 @@
   fmt,
   hyperscan,
   opencv,
-  tbb_2021,
+  tbb_2022_0,
   fetchFromGitHub,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     fmt
     hyperscan
     opencv
-    tbb_2021
+    tbb_2022_0
   ];
 
   strictDeps = true;
