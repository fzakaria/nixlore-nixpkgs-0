From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zfs_2_3: 2.3.4 -> 2.3.5
Date: Mon, 17 Nov 2025 22:48:30 +0000
Message-ID: <462723.patch.9360b6473fb3@nixpkgs.nixlore.dev>
In-Reply-To: <462723@nixpkgs.nixlore.dev>
References: <462723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462723/commits/9360b6473fb32be3fd1be1a8beeb2bae174c5aa5
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openzfs/zfs/compare/zfs-2.3.4...zfs-2.3.5

Changelog: https://github.com/openzfs/zfs/releases/tag/zfs-2.3.5
---
 pkgs/os-specific/linux/zfs/2_3.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/2_3.nix b/pkgs/os-specific/linux/zfs/2_3.nix
index 224070a720d1..95ffd61de20b 100644
--- a/pkgs/os-specific/linux/zfs/2_3.nix
+++ b/pkgs/os-specific/linux/zfs/2_3.nix
@@ -13,10 +13,10 @@ callPackage ./generic.nix args {
   kernelModuleAttribute = "zfs_2_3";
 
   kernelMinSupportedMajorMinor = "4.18";
-  kernelMaxSupportedMajorMinor = "6.16";
+  kernelMaxSupportedMajorMinor = "6.17";
 
   # this package should point to the latest release.
-  version = "2.3.4";
+  version = "2.3.5";
 
   extraPatches = [
     (fetchpatch {
@@ -38,5 +38,5 @@ callPackage ./generic.nix args {
     amarshall
   ];
 
-  hash = "sha256-8BSuDRDyqPGAiyGGxFyEZIcXB+cKsKk25jcFPrSK3GI=";
+  hash = "sha256-zTDdoQWbguKeWjQH5+FOTDhxfs3e7UPFnUX8ZugHQy4=";
 }
