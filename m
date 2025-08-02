From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/59] labplot: disable Cantor
Date: Sat, 02 Aug 2025 07:02:10 +0000
Message-ID: <430298.patch.bfc8e3c99a97@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/bfc8e3c99a9731289429cc12823fa0497816d259
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This uses the old Qt5 version which will be deleted soon.
---
 pkgs/applications/science/math/labplot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/labplot/default.nix b/pkgs/applications/science/math/labplot/default.nix
index a998b1c26016..1866c4eeb78f 100644
--- a/pkgs/applications/science/math/labplot/default.nix
+++ b/pkgs/applications/science/math/labplot/default.nix
@@ -33,7 +33,7 @@
   netcdf,
   cfitsio,
   libcerf,
-  cantor,
+  # cantor,
   zlib,
   lz4,
   readstat,
@@ -97,7 +97,7 @@ stdenv.mkDerivation rec {
     netcdf
     cfitsio
     libcerf
-    cantor
+    # cantor
     zlib
     lz4
     readstat
