From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limine: 12.4.1 -> 12.4.2
Date: Sun, 12 Jul 2026 03:18:20 +0000
Message-ID: <540936.patch.9f39903caf8f@nixpkgs.nixlore.dev>
In-Reply-To: <540936@nixpkgs.nixlore.dev>
References: <540936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540936/commits/9f39903caf8fa2e6c3759d34bf9a10329966db0d
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Limine-Bootloader/Limine/blob/v12.4.2/ChangeLog
Diff: https://github.com/Limine-Bootloader/Limine/compare/v12.4.1...v12.4.2
---
 pkgs/by-name/li/limine/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index a7a5872c9416..2c40a6b6b2b0 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -1,6 +1,5 @@
 # Derivation containing the Limine host tool and the compiled bootloader
 {
-  fetchpatch,
   fetchurl,
   lib,
   llvmPackages,
@@ -48,14 +47,14 @@ in
 # as bootloader for various platforms and corresponding binary and helper files.
 stdenv.mkDerivation (finalAttrs: {
   pname = "limine";
-  version = "12.4.1";
+  version = "12.4.2";
 
   # We don't use the Git source but the release tarball, as the source has a
   # `./bootstrap` script performing network access to download resources.
   # Packaging that in Nix is very cumbersome.
   src = fetchurl {
     url = "https://github.com/Limine-Bootloader/Limine/releases/download/v${finalAttrs.version}/limine-${finalAttrs.version}.tar.gz";
-    hash = "sha256-LcpQkn1WTYCiRvLEmk31ii1KN62jHINb0oAoiF9t5V8=";
+    hash = "sha256-mrNz84nKqeY9wpintFr1NRrJpNAPgE9owcumGYZc2t4=";
   };
 
   enableParallelBuilding = true;
