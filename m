From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zfs_2_3: 2.3.8 -> 2.3.9
Date: Sat, 22 Aug 2026 12:30:45 +0000
Message-ID: <555379.patch.6024fa22c96e@nixpkgs.nixlore.dev>
In-Reply-To: <555379@nixpkgs.nixlore.dev>
References: <555379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555379/commits/6024fa22c96e5ceaa092f38eda01767cd39e5840
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openzfs/zfs/compare/zfs-2.3.8...zfs-2.3.9

Changelog: https://github.com/openzfs/zfs/releases/tag/zfs-2.3.9
(cherry picked from commit c281f2d7efe6900c7fdd7395fea839ace8d0cde7)
---
 pkgs/os-specific/linux/zfs/2_3.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/2_3.nix b/pkgs/os-specific/linux/zfs/2_3.nix
index 34e173e12d78..cd6312786921 100644
--- a/pkgs/os-specific/linux/zfs/2_3.nix
+++ b/pkgs/os-specific/linux/zfs/2_3.nix
@@ -3,7 +3,6 @@
   lib,
   nixosTests,
   stdenv,
-  fetchpatch,
   ...
 }@args:
 
@@ -13,10 +12,10 @@ callPackage ./generic.nix args {
   kernelModuleAttribute = "zfs_2_3";
 
   kernelMinSupportedMajorMinor = "4.18";
-  kernelMaxSupportedMajorMinor = "7.0";
+  kernelMaxSupportedMajorMinor = "7.2";
 
   # this package should point to the latest release.
-  version = "2.3.8";
+  version = "2.3.9";
 
   tests = {
     inherit (nixosTests.zfs) series_2_3;
@@ -30,5 +29,5 @@ callPackage ./generic.nix args {
     amarshall
   ];
 
-  hash = "sha256-qNBInNRpWrmImcermSHC0emYmnnjNvxWj3QnGtA6SUg=";
+  hash = "sha256-JQc9JOJLrqKUqFowg+Bs2d2YWQXBjTqCCelL5JpnvyQ=";
 }
