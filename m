From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] feishin: 1.1.0 -> 1.2.0
Date: Mon, 09 Mar 2026 15:19:35 +0000
Message-ID: <498264.patch.ac17a97b57a0@nixpkgs.nixlore.dev>
In-Reply-To: <498264@nixpkgs.nixlore.dev>
References: <498264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498264/commits/ac17a97b57a07d921eb8a6c18597960aa4fa6d22
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aa280a3ac63d842aea048f3db1e09563a8e0b7f7)
---
 pkgs/by-name/fe/feishin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
index 2b7b565f222d..ad5a61e44302 100644
--- a/pkgs/by-name/fe/feishin/package.nix
+++ b/pkgs/by-name/fe/feishin/package.nix
@@ -15,13 +15,13 @@
 }:
 let
   pname = "feishin";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "jeffvli";
     repo = "feishin";
     tag = "v${version}";
-    hash = "sha256-Fz50mpwBc8a7XRo0CLPppPdb1pWwi4Dnr+COlBszsPc=";
+    hash = "sha256-acNUXvmj964pO8h2fsGfex2BeIshExMWe0w/QmtikkM=";
   };
 
   electron = electron_39;
@@ -40,8 +40,8 @@ buildNpmPackage {
       version
       src
       ;
-    fetcherVersion = 2;
-    hash = "sha256-cIHwCZg7sf4phEZMCX4Y/4CGnGEPvL1spNt4GgEVLPw=";
+    fetcherVersion = 3;
+    hash = "sha256-gQooubVt2kDOGq4GEZIT+pQcPnzss9QmqTO9kD5Kx58=";
   };
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
