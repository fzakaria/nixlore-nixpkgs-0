From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limine{,-full}: 12.6.1 -> 12.7.0
Date: Sat, 05 Sep 2026 04:18:49 +0000
Message-ID: <560101.patch.63267eedfca1@nixpkgs.nixlore.dev>
In-Reply-To: <560101@nixpkgs.nixlore.dev>
References: <560101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560101/commits/63267eedfca1d556956d13d33e9f2dfc2f6573d3
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Limine-Bootloader/Limine/releases/tag/v12.7.0
Diff: https://github.com/Limine-Bootloader/Limine/compare/v12.6.1...v12.7.0

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/li/limine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index 6ec5e1edc731..c0228e481b55 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -47,14 +47,14 @@ in
 # as bootloader for various platforms and corresponding binary and helper files.
 stdenv.mkDerivation (finalAttrs: {
   pname = "limine";
-  version = "12.6.1";
+  version = "12.7.0";
 
   # We don't use the Git source but the release tarball, as the source has a
   # `./bootstrap` script performing network access to download resources.
   # Packaging that in Nix is very cumbersome.
   src = fetchurl {
     url = "https://github.com/Limine-Bootloader/Limine/releases/download/v${finalAttrs.version}/limine-${finalAttrs.version}.tar.gz";
-    hash = "sha256-dt43aM3RBv9UzcuqJcVjlx7kHqF7Eamw/9VXPSsCXAA=";
+    hash = "sha256-nun1IDdh9RE0Dx7RG6qaqGUma7ZXJQCdxtLYgo/3AxI=";
   };
 
   enableParallelBuilding = true;
