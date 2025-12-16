From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: 1.21.1-unstable-2025-12-08 -> 1.21.1-unstable-2025-12-15
Date: Tue, 16 Dec 2025 18:43:36 +0000
Message-ID: <471431.patch.c0cafb8db747@nixpkgs.nixlore.dev>
In-Reply-To: <471431@nixpkgs.nixlore.dev>
References: <471431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471431/commits/c0cafb8db747358c79fbd601ee46daf32674d5d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipxe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index c72a70ee6065..6a9a8148e969 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -48,7 +48,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipxe";
-  version = "1.21.1-unstable-2025-12-08";
+  version = "1.21.1-unstable-2025-12-15";
 
   nativeBuildInputs = [
     mtools
@@ -66,8 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ipxe";
     repo = "ipxe";
-    rev = "c7f129fedef8c576c3399e20defcb32ad16fad36";
-    hash = "sha256-myPgcOTXtfii5s9MGXZTv8AhfOppN5PGkJAlwrLZnxc=";
+    rev = "3d5cd3d79e8d8adb723e9e560a636947e19114a3";
+    hash = "sha256-6wALX6PtiMxZN164eDZ3ty/QHi42Lg+hm3xkSYSMtYs=";
   };
 
   # Calling syslinux on a FAT image isn't going to work on Aarch64.
