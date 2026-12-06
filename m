From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] zfs_2_4: 2.4.4 -> 2.4.5
Date: Sun, 06 Dec 2026 01:23:09 +0000
Message-ID: <598159.patch.379dd002b492@nixpkgs.nixlore.dev>
In-Reply-To: <598159@nixpkgs.nixlore.dev>
References: <598159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598159/commits/379dd002b492fa9f22837b9b251d9257d78f02b9
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally.

(cherry picked from commit d35c46353b75fc8cbf242ac8b0b539433749c572)
---
 pkgs/os-specific/linux/zfs/2_4.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/2_4.nix b/pkgs/os-specific/linux/zfs/2_4.nix
index b3f4ea1291a5..65dcd62ce85c 100644
--- a/pkgs/os-specific/linux/zfs/2_4.nix
+++ b/pkgs/os-specific/linux/zfs/2_4.nix
@@ -12,10 +12,10 @@ callPackage ./generic.nix args {
   kernelModuleAttribute = "zfs_2_4";
 
   kernelMinSupportedMajorMinor = "4.18";
-  kernelMaxSupportedMajorMinor = "7.2";
+  kernelMaxSupportedMajorMinor = "7.3";
 
   # this package should point to the latest release.
-  version = "2.4.4";
+  version = "2.4.5";
 
   # if adding a patch here, check if it also needs to be applied to zfs_unstable
   extraPatches = [ ];
@@ -32,5 +32,5 @@ callPackage ./generic.nix args {
     amarshall
   ];
 
-  hash = "sha256-ZgfHTPsNoeDq6GKP4Xiti7Keis3vIZLDaTGQjgCItIc=";
+  hash = "sha256-rKMz08ypffHFvbgcCWW8SYW+xotu65tZ6g1fai4XFu0=";
 }
