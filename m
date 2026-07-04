From: "Daniel Schaefer" <dhs@frame.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreboot-toolchain: 26.03 -> 26.06
Date: Sat, 04 Jul 2026 16:11:16 +0000
Message-ID: <538427.patch.88f5e71492e7@nixpkgs.nixlore.dev>
In-Reply-To: <538427@nixpkgs.nixlore.dev>
References: <538427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538427/commits/88f5e71492e70e79a41b0f9fa5c2a9bbc90a206d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Daniel Schaefer <dhs@frame.work>
(cherry picked from commit e12059e66d886d3559b22af9a5bb8dbc94320bd3)
---
 .../tools/misc/coreboot-toolchain/default.nix |  4 +--
 .../tools/misc/coreboot-toolchain/stable.nix  | 31 ++++++++++++-------
 2 files changed, 21 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index 2279ff8e5d4f..64359f53bd22 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -26,12 +26,12 @@ let
 
       stdenvNoCC.mkDerivation (finalAttrs: {
         pname = "coreboot-toolchain-${arch}";
-        version = "26.03";
+        version = "26.06";
 
         src = fetchgit {
           url = "https://review.coreboot.org/coreboot";
           rev = finalAttrs.version;
-          hash = "sha256-9ollzu6vtU+uHibvV/B5N70ZVl701kuI/orWlFZLjIU=";
+          hash = "sha256-MESai+UGo/Ref5t1VcgCrgQk+2ZeZW4Vh0xk3Z5v8ZE=";
           fetchSubmodules = false;
           leaveDotGit = true;
           postFetch = ''
diff --git a/pkgs/development/tools/misc/coreboot-toolchain/stable.nix b/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
index 192c1e3fe3e0..008cf2d4e1ed 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
@@ -22,31 +22,38 @@
     };
   }
   {
-    name = "gcc-14.2.0.tar.xz";
+    name = "gcc-15.2.0.tar.xz";
     archive = fetchurl {
-      sha256 = "1j9wdznsp772q15w1kl5ip0gf0bh8wkanq2sdj12b7mzkk39pcx7";
-      url = "mirror://gnu/gcc/gcc-14.2.0/gcc-14.2.0.tar.xz";
+      sha256 = "0knj4ph6y7r7yhnp1v4339af7mki5nkh7ni9b948433bhabdk3s3";
+      url = "mirror://gnu/gcc/gcc-15.2.0/gcc-15.2.0.tar.xz";
     };
   }
   {
-    name = "binutils-2.45.tar.xz";
+    name = "binutils-2.45.1.tar.xz";
     archive = fetchurl {
-      sha256 = "1lpmpszs3lk9mcg7yn0m312745kbc8vlazn95h79i25ikizhw365";
-      url = "mirror://gnu/binutils/binutils-2.45.tar.xz";
+      sha256 = "199sa5igipbvz2zg0j1zgvrybphgcznq2bcnjpngs64xzvk03qaz";
+      url = "mirror://gnu/binutils/binutils-2.45.1.tar.xz";
     };
   }
   {
-    name = "acpica-unix-20250807.tar.gz";
+    name = "acpica-unix-20251212.tar.gz";
     archive = fetchurl {
-      sha256 = "0cwfm7i5a2fqq35hznnal38pgxgmnkm0v2xkb82jm1yv9014rjpa";
-      url = "https://downloadmirror.intel.com/864114/acpica-unix-20250807.tar.gz";
+      sha256 = "06azmpymppycmri6wf64pgf100k7gl2sxaddnl5xsm41bwj26r28";
+      url = "https://github.com/acpica/acpica/releases/download/20251212/acpica-unix-20251212.tar.gz";
     };
   }
   {
-    name = "nasm-2.16.03.tar.bz2";
+    name = "cmake-4.0.3.tar.gz";
     archive = fetchurl {
-      sha256 = "0mwynbnn7c4ay4rpcsyp99j49sa6j3p8gk5pigwssqfdkcaxxwxy";
-      url = "https://www.nasm.us/pub/nasm/releasebuilds/2.16.03/nasm-2.16.03.tar.bz2";
+      sha256 = "1yrzkwkr2nxl8hcjkk333l9ycbw9prkg363k4km609kknyvkfdcd";
+      url = "https://cmake.org/files/v4.0/cmake-4.0.3.tar.gz";
+    };
+  }
+  {
+    name = "nasm-3.01.tar.bz2";
+    archive = fetchurl {
+      sha256 = "1cf08p8ak15sksbzfyjxaiqggkjwc35f9yzjc9w29wzfn3riyyvs";
+      url = "https://www.nasm.us/pub/nasm/releasebuilds/3.01/nasm-3.01.tar.bz2";
     };
   }
 ]
