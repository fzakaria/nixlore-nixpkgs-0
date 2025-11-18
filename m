From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] zfs_2_2: 2.2.8 -> 2.2.9
Date: Tue, 18 Nov 2025 15:54:22 +0000
Message-ID: <462927.patch.bfdd6e9bad19@nixpkgs.nixlore.dev>
In-Reply-To: <462927@nixpkgs.nixlore.dev>
References: <462927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462927/commits/bfdd6e9bad19e205374ae4684ef6050cec625bc1
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/openzfs/zfs/releases/tag/zfs-2.2.9
---
 pkgs/os-specific/linux/zfs/2_2.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/2_2.nix b/pkgs/os-specific/linux/zfs/2_2.nix
index bdd58548f2e8..872713c751d2 100644
--- a/pkgs/os-specific/linux/zfs/2_2.nix
+++ b/pkgs/os-specific/linux/zfs/2_2.nix
@@ -11,10 +11,10 @@ callPackage ./generic.nix args {
   # this attribute is the correct one for this package.
   kernelModuleAttribute = "zfs_2_2";
   # check the release notes for compatible kernels
-  kernelCompatible = kernel: kernel.kernelOlder "6.16";
+  kernelCompatible = kernel: kernel.kernelOlder "6.18";
 
   # this package should point to the latest release.
-  version = "2.2.8";
+  version = "2.2.9";
 
   tests = {
     inherit (nixosTests.zfs) series_2_2;
@@ -28,5 +28,5 @@ callPackage ./generic.nix args {
     amarshall
   ];
 
-  hash = "sha256-ZYgC8L4iI9ewaC7rkMFSRAKeTWr72N5aRP98VLL4oqo=";
+  hash = "sha256-o8rsBtWo4d/gKmMRA1RysPBYZaO8GxQ4rZcJKmgMMsY=";
 }
