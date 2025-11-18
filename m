From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] zfs_2_3: 2.3.4 -> 2.3.5
Date: Tue, 18 Nov 2025 15:54:17 +0000
Message-ID: <462927.patch.87cc6a5b51d4@nixpkgs.nixlore.dev>
In-Reply-To: <462927@nixpkgs.nixlore.dev>
References: <462927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462927/commits/87cc6a5b51d42359c13022e7c85603dc31f203ed
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openzfs/zfs/compare/zfs-2.3.4...zfs-2.3.5

Changelog: https://github.com/openzfs/zfs/releases/tag/zfs-2.3.5
(cherry picked from commit 9360b6473fb32be3fd1be1a8beeb2bae174c5aa5)
---
 pkgs/os-specific/linux/zfs/2_3.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/2_3.nix b/pkgs/os-specific/linux/zfs/2_3.nix
index 23efbb180217..7ba87585eba1 100644
--- a/pkgs/os-specific/linux/zfs/2_3.nix
+++ b/pkgs/os-specific/linux/zfs/2_3.nix
@@ -11,10 +11,10 @@ callPackage ./generic.nix args {
   # this attribute is the correct one for this package.
   kernelModuleAttribute = "zfs_2_3";
   # check the release notes for compatible kernels
-  kernelCompatible = kernel: kernel.kernelOlder "6.17";
+  kernelCompatible = kernel: kernel.kernelOlder "6.18";
 
   # this package should point to the latest release.
-  version = "2.3.4";
+  version = "2.3.5";
 
   tests = {
     inherit (nixosTests.zfs) series_2_3;
@@ -28,5 +28,5 @@ callPackage ./generic.nix args {
     amarshall
   ];
 
-  hash = "sha256-8BSuDRDyqPGAiyGGxFyEZIcXB+cKsKk25jcFPrSK3GI=";
+  hash = "sha256-zTDdoQWbguKeWjQH5+FOTDhxfs3e7UPFnUX8ZugHQy4=";
 }
