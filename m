From: "moversity" <148445403+moversity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zfs_2_4: 2.4.1 -> 2.4.2
Date: Wed, 13 May 2026 01:11:14 +0000
Message-ID: <519604.patch.c7e2f5b8ad54@nixpkgs.nixlore.dev>
In-Reply-To: <519604@nixpkgs.nixlore.dev>
References: <519604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519604/commits/c7e2f5b8ad54e4193e6b630cf462678cbf24e203
X-GitHub-Login: moversity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: openzfs/zfs@zfs-2.4.1...zfs-2.4.2

Changelog: https://github.com/openzfs/zfs/releases/tag/zfs-2.4.2
---
 pkgs/os-specific/linux/zfs/2_4.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/2_4.nix b/pkgs/os-specific/linux/zfs/2_4.nix
index e63787fd7a4b..5752d198e755 100644
--- a/pkgs/os-specific/linux/zfs/2_4.nix
+++ b/pkgs/os-specific/linux/zfs/2_4.nix
@@ -13,10 +13,10 @@ callPackage ./generic.nix args {
   kernelModuleAttribute = "zfs_2_4";
 
   kernelMinSupportedMajorMinor = "4.18";
-  kernelMaxSupportedMajorMinor = "6.19";
+  kernelMaxSupportedMajorMinor = "7.0";
 
   # this package should point to the latest release.
-  version = "2.4.1";
+  version = "2.4.2";
 
   tests = {
     inherit (nixosTests.zfs) series_2_4;
@@ -30,5 +30,5 @@ callPackage ./generic.nix args {
     amarshall
   ];
 
-  hash = "sha256-gapM2PNVOjhwGw6TAZF6QDxLza7oqOf1tpj7q0EN9Vg=";
+  hash = "sha256-OqsKHzyFjjyX8CoajDGydY4TbuQqMA37PIaEOL+vDug=";
 }
