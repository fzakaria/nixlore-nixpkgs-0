From: "Ai-Ya-Ya" <spg2500@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] haskellPackages.HDBC: update name of unixODBC
Date: Wed, 25 Mar 2026 21:16:05 +0000
Message-ID: <503508.patch.65b86eb499b4@nixpkgs.nixlore.dev>
In-Reply-To: <503508@nixpkgs.nixlore.dev>
References: <503508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503508/commits/65b86eb499b4174dfcf632cda1a1f4d5600526a1
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unixodbc -> unixODBC
---
 .../haskell-modules/hackage-packages.nix      | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index ebdd9297374a..ae8359947fa2 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -17676,7 +17676,7 @@ self: {
       HDBC,
       mtl,
       time,
-      unixodbc,
+      unixODBC,
       utf8-string,
     }:
     mkDerivation {
@@ -17694,11 +17694,11 @@ self: {
         time
         utf8-string
       ];
-      librarySystemDepends = [ unixodbc ];
+      librarySystemDepends = [ unixODBC ];
       description = "ODBC driver for HDBC";
       license = lib.licenses.bsd3;
     }
-  ) { inherit (pkgs) unixodbc; };
+  ) { unixODBC = null; };
 
   HDBC-postgresql = callPackage (
     {
@@ -364729,7 +364729,7 @@ self: {
       base,
       hsql,
       old-time,
-      unixodbc,
+      unixODBC,
     }:
     mkDerivation {
       pname = "hsql-odbc";
@@ -364740,12 +364740,12 @@ self: {
         hsql
         old-time
       ];
-      librarySystemDepends = [ unixodbc ];
+      librarySystemDepends = [ unixODBC ];
       description = "A Haskell Interface to ODBC";
       license = lib.licenses.bsd3;
       hydraPlatforms = lib.platforms.none;
     }
-  ) { inherit (pkgs) unixodbc; };
+  ) { unixODBC = null; };
 
   hsql-postgresql = callPackage (
     {
@@ -499179,7 +499179,7 @@ self: {
       text,
       time,
       transformers,
-      unixodbc,
+      unixODBC,
       unliftio-core,
       weigh,
     }:
@@ -499206,7 +499206,7 @@ self: {
         transformers
         unliftio-core
       ];
-      librarySystemDepends = [ unixodbc ];
+      librarySystemDepends = [ unixODBC ];
       executableHaskellDepends = [
         base
         bytestring
@@ -499233,7 +499233,7 @@ self: {
       license = lib.licenses.bsd3;
       mainProgram = "odbc";
     }
-  ) { inherit (pkgs) unixodbc; };
+  ) { unixODBC = null; };
 
   odd-jobs = callPackage (
     {
@@ -646195,7 +646195,7 @@ self: {
       logging,
       text,
       transformers,
-      unixodbc,
+      unixODBC,
     }:
     mkDerivation {
       pname = "sqlcli";
@@ -646207,13 +646207,13 @@ self: {
         text
         transformers
       ];
-      librarySystemDepends = [ unixodbc ];
+      librarySystemDepends = [ unixODBC ];
       description = "Bindings for SQL/CLI (ODBC) C API";
       license = lib.licenses.bsd3;
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
-  ) { inherit (pkgs) unixodbc; };
+  ) { unixODBC = null; };
 
   sqlcli-odbc = callPackage (
     {
