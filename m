From: "Luna Simons" <luna@bddvlpr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] collision: 3.11.0 -> 3.14.0
Date: Sat, 14 Mar 2026 07:52:23 +0000
Message-ID: <499774.patch.3234463d2356@nixpkgs.nixlore.dev>
In-Reply-To: <499774@nixpkgs.nixlore.dev>
References: <499774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499774/commits/3234463d235662f31d19ef15c7da1bf71d07d1c0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 276b211fcf864cc55b8c6f9004f54efc8a1618fe)
---
 pkgs/by-name/co/collision/package.nix | 9 +++------
 pkgs/by-name/co/collision/shards.nix  | 8 ++++----
 2 files changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/co/collision/package.nix b/pkgs/by-name/co/collision/package.nix
index 25e3cd365bf4..6db7a98073ce 100644
--- a/pkgs/by-name/co/collision/package.nix
+++ b/pkgs/by-name/co/collision/package.nix
@@ -21,13 +21,13 @@
 
 crystal.buildCrystalPackage rec {
   pname = "Collision";
-  version = "3.11.0";
+  version = "3.14.0";
 
   src = fetchFromGitHub {
     owner = "GeopJr";
     repo = "Collision";
-    rev = "v${version}";
-    hash = "sha256-OCFy7DFSRsqiw+b6zlJy9Us44zQXf150zVDu3GmclOk=";
+    tag = "v${version}";
+    hash = "sha256-GcCqItSHUhhS0yrOM8bMzkVsVHyC97c+yccw5ZP61IU=";
   };
 
   postPatch = ''
@@ -100,9 +100,6 @@ crystal.buildCrystalPackage rec {
         supportedFeatures = [ "silent" ];
       }
     ];
-    shardLock = runCommand "shard.lock" { inherit src; } ''
-      cp $src/shard.lock $out
-    '';
   };
 
   meta = {
diff --git a/pkgs/by-name/co/collision/shards.nix b/pkgs/by-name/co/collision/shards.nix
index 531500258461..1ea26ad4ac42 100644
--- a/pkgs/by-name/co/collision/shards.nix
+++ b/pkgs/by-name/co/collision/shards.nix
@@ -11,13 +11,13 @@
   };
   "gi-crystal" = {
     url = "https://github.com/hugopl/gi-crystal.git";
-    rev = "v0.25.0";
-    sha256 = "0lgs85khg6yzmw7vnkjxygrga1618440hayjc51jmjcfh2lff1k2";
+    rev = "v0.25.1";
+    sha256 = "0283isgrann4r3ily8c7fip0x6h947g9s3hgmrja0m6si3lkgizs";
   };
   "gtk4" = {
     url = "https://github.com/hugopl/gtk4.cr.git";
-    rev = "v0.17.0";
-    sha256 = "0lv3nvsanxi4g2322zvkf1jxx5zgzaapk228vcw2cl0ja1drm06d";
+    rev = "v0.18.0";
+    sha256 = "03kab6nbkgxnnrp7g0gr4cv7rjsp7y8m7kz2rzb1ci63qzkzqlqi";
   };
   "harfbuzz" = {
     url = "https://github.com/hugopl/harfbuzz.cr.git";
