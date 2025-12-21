From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreboot-toolchain: 25.09 -> 25.12
Date: Sun, 21 Dec 2025 00:13:16 +0000
Message-ID: <472840.patch.5fdb9d818fd6@nixpkgs.nixlore.dev>
In-Reply-To: <472840@nixpkgs.nixlore.dev>
References: <472840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472840/commits/5fdb9d818fd6cca1bf9ae233d7f523e2521f5f3e
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/coreboot-toolchain/default.nix        |  4 ++--
 .../tools/misc/coreboot-toolchain/stable.nix         | 12 ++++++------
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index 21310886cbc7..403f8601a2f6 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -26,12 +26,12 @@ let
 
       stdenvNoCC.mkDerivation (finalAttrs: {
         pname = "coreboot-toolchain-${arch}";
-        version = "25.09";
+        version = "25.12";
 
         src = fetchgit {
           url = "https://review.coreboot.org/coreboot";
           rev = finalAttrs.version;
-          hash = "sha256-GMLhGspaS+SsldYFwhMoxzpFgU6alm6WASv3lp/FRRY=";
+          hash = "sha256-zm1M+iveBxE/8/vIXZz1KoFkMaKW+bsQM4me5T6WqVY=";
           fetchSubmodules = false;
           leaveDotGit = true;
           postFetch = ''
diff --git a/pkgs/development/tools/misc/coreboot-toolchain/stable.nix b/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
index ffe9ffadf177..192c1e3fe3e0 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
@@ -29,17 +29,17 @@
     };
   }
   {
-    name = "binutils-2.44.tar.xz";
+    name = "binutils-2.45.tar.xz";
     archive = fetchurl {
-      sha256 = "0dvj6zs7fcfm5bln1k9ma1h96a4wqi79s3i4p7fnfgnnb7h1f86f";
-      url = "mirror://gnu/binutils/binutils-2.44.tar.xz";
+      sha256 = "1lpmpszs3lk9mcg7yn0m312745kbc8vlazn95h79i25ikizhw365";
+      url = "mirror://gnu/binutils/binutils-2.45.tar.xz";
     };
   }
   {
-    name = "acpica-unix-20250404.tar.gz";
+    name = "acpica-unix-20250807.tar.gz";
     archive = fetchurl {
-      sha256 = "0593dicbdx5qcx13ari1c0rhsay09bwwsq6w94pcjbfbws4m92f0";
-      url = "https://downloadmirror.intel.com/852044/acpica-unix-20250404.tar.gz";
+      sha256 = "0cwfm7i5a2fqq35hznnal38pgxgmnkm0v2xkb82jm1yv9014rjpa";
+      url = "https://downloadmirror.intel.com/864114/acpica-unix-20250807.tar.gz";
     };
   }
   {
