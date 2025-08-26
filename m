From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcl: 1.15.0 -> 1.15.1
Date: Tue, 26 Aug 2025 23:34:05 +0000
Message-ID: <437330.patch.647c5bcfcd3a@nixpkgs.nixlore.dev>
In-Reply-To: <437330@nixpkgs.nixlore.dev>
References: <437330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437330/commits/647c5bcfcd3a203311e09acb25f64f5de40e6124
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/PointCloudLibrary/pcl/compare/pcl-1.15.0...pcl-1.15.1

Changelog:
https://github.com/PointCloudLibrary/pcl/releases/tag/pcl-1.15.1
---
 pkgs/by-name/pc/pcl/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pc/pcl/package.nix b/pkgs/by-name/pc/pcl/package.nix
index 96513d713882..be11d204e41d 100644
--- a/pkgs/by-name/pc/pcl/package.nix
+++ b/pkgs/by-name/pc/pcl/package.nix
@@ -15,6 +15,7 @@
   libpcap,
   libusb1,
   llvmPackages,
+  nanoflann,
 
   # nativeBuildInputs
   boost,
@@ -32,13 +33,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pcl";
-  version = "1.15.0";
+  version = "1.15.1";
 
   src = fetchFromGitHub {
     owner = "PointCloudLibrary";
     repo = "pcl";
     tag = "pcl-${finalAttrs.version}";
-    hash = "sha256-UCuQMWGwe+YxeGj0Y6m5IT58NW2lAWN5RqyZnvyFSr4=";
+    hash = "sha256-+KyaajJM0I5CAcr8AiOLC4TkGV3Gm73a0/X8LQWFZMI=";
   };
 
   strictDeps = true;
@@ -62,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpcap
     libsForQt5.qtbase
     libusb1
+    nanoflann
   ]
   ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
 
