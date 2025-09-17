From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] garage_2: 2.0.0 -> 2.1.0
Date: Wed, 17 Sep 2025 14:41:26 +0000
Message-ID: <443762.patch.660f0a87fa8e@nixpkgs.nixlore.dev>
In-Reply-To: <443762@nixpkgs.nixlore.dev>
References: <443762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443762/commits/660f0a87fa8e15f5e7807f28620bcd75bda388d3
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.deuxfleurs.fr/Deuxfleurs/garage/releases/tag/v2.1.0
(cherry picked from commit 703829ee20895a9f2c6f4669ea38d0ab9d0ec11e)
---
 pkgs/tools/filesystems/garage/default.nix | 10 +++++-----
 pkgs/top-level/all-packages.nix           |  2 +-
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index 8bef963c9715..32cf2cbb31f7 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -134,10 +134,10 @@ rec {
     cargoHash = "sha256-mWLsOTWxzMdDfzEDu+WHJ12SVscEVfBVuOTVFbfnk0g=";
   };
 
-  garage_2_0_0 = generic {
-    version = "2.0.0";
-    hash = "sha256-dn7FoouF+5qmW6fcC20bKQSc6D2G9yrWdBK3uN3bF58=";
-    cargoHash = "sha256-6VM/EesrUIaQOeDGqzb0kOqMz4hW7zBJUnaRQ9C3cqc=";
+  garage_2_1_0 = generic {
+    version = "2.1.0";
+    hash = "sha256-GGwF6kVIJ7MPvO6VRj2ebquJEjJQBwpW18P6L2sGVDs=";
+    cargoHash = "sha256-0pT2fqseN1numJZdC0FFg1JXbDq1YmlmBPQVbOpxtkw=";
   };
 
   garage_0_8 = garage_0_8_7;
@@ -147,7 +147,7 @@ rec {
   garage_1_x = garage_1_3_0;
   garage_1 = garage_1_x;
 
-  garage_2 = garage_2_0_0;
+  garage_2 = garage_2_1_0;
 
   garage = garage_1_x;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c6636166c89..4c3991d06810 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3047,7 +3047,7 @@ with pkgs;
     garage_1_x
     garage_1
 
-    garage_2_0_0
+    garage_2_1_0
     garage_2
     ;
 
