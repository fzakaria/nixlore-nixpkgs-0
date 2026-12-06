From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] zfs_unstable: 2.4.4 -> 2.4.5
Date: Sun, 06 Dec 2026 01:24:31 +0000
Message-ID: <598159.patch.40b4c4ff3c90@nixpkgs.nixlore.dev>
In-Reply-To: <598159@nixpkgs.nixlore.dev>
References: <598159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598159/commits/40b4c4ff3c907b5b604f1dada62b73b2524b8170
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/openzfs/zfs/releases/tag/zfs-2.4.5
(cherry picked from commit 3e8dcf51c2f007ec3655319c879c6277cae8f478)
---
 pkgs/os-specific/linux/zfs/unstable.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
index d599f75359e7..c341a134c2df 100644
--- a/pkgs/os-specific/linux/zfs/unstable.nix
+++ b/pkgs/os-specific/linux/zfs/unstable.nix
@@ -10,13 +10,13 @@ callPackage ./generic.nix args {
   kernelModuleAttribute = "zfs_unstable";
 
   kernelMinSupportedMajorMinor = "4.18";
-  kernelMaxSupportedMajorMinor = "7.2";
+  kernelMaxSupportedMajorMinor = "7.3";
 
   # this package should point to a version / git revision compatible with the latest kernel release
   # IMPORTANT: Always use a tagged release candidate or commits from the
   # zfs-<version>-staging branch, because this is tested by the OpenZFS
   # maintainers.
-  version = "2.4.4";
+  version = "2.4.5";
   # rev = "";
 
   # if adding a patch here, check if it also needs to be applied to the stable branches
@@ -26,7 +26,7 @@ callPackage ./generic.nix args {
     inherit (nixosTests.zfs) unstable;
   };
 
-  hash = "sha256-ZgfHTPsNoeDq6GKP4Xiti7Keis3vIZLDaTGQjgCItIc=";
+  hash = "sha256-rKMz08ypffHFvbgcCWW8SYW+xotu65tZ6g1fai4XFu0=";
 
   extraLongDescription = ''
     This is "unstable" ZFS, and will usually be a pre-release version of ZFS.
