From: "Gwendal Beaumont" <gwendal.beaumont@imt-atlantique.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glycin-loaders: 2.0.5 -> 2.0.7
Date: Sat, 29 Nov 2025 09:01:56 +0000
Message-ID: <466194.patch.264a395e7fdb@nixpkgs.nixlore.dev>
In-Reply-To: <466194@nixpkgs.nixlore.dev>
References: <466194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466194/commits/264a395e7fdb3d32c47867b8a7bc0225ccffb066
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/glycin/-/compare/2.0.5...2.0.7
(cherry picked from commit f1b99c1479c043e62ac0ba2ddb229508c67c9ccf)
---
 pkgs/by-name/gl/glycin-loaders/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glycin-loaders/package.nix b/pkgs/by-name/gl/glycin-loaders/package.nix
index 2b4f70aeafba..00a6c7258dba 100644
--- a/pkgs/by-name/gl/glycin-loaders/package.nix
+++ b/pkgs/by-name/gl/glycin-loaders/package.nix
@@ -25,17 +25,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "glycin-loaders";
-  version = "2.0.5";
+  version = "2.0.7";
 
   src = fetchurl {
     url = "mirror://gnome/sources/glycin/${lib.versions.majorMinor finalAttrs.version}/glycin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-hK431LVux1WH/TtDs00Jw64T9sBu2LKWobOyCgGOf80=";
+    hash = "sha256-xBasKbbT7NxnuQwVU3uhKTzrevlvoQHK5nt9HTflCrA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
     name = "glycin-loaders-deps-${finalAttrs.version}";
-    hash = "sha256-U5Ro3ahrYK+B+82bchkdoXR4BwtCBn18oKcqeXl39ag=";
+    hash = "sha256-UVVVjMt4vWkLob0H/MxIaW6rkBSFImu+5dezaCnc3Q8=";
     dontConfigure = true;
   };
 
