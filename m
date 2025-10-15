From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/73] haskellPackages.cabal2nix-unstable: 2025-10-25 -> 2025-10-31
Date: Wed, 15 Oct 2025 13:11:50 +0000
Message-ID: <452254.patch.b69a73923f69@nixpkgs.nixlore.dev>
In-Reply-To: <452254@nixpkgs.nixlore.dev>
References: <452254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452254/commits/b69a73923f69ed5c9333525ed186fda999327cc0
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cabal2nix-unstable/cabal2nix.nix          |  6 +-
 .../distribution-nixpkgs.nix                  |  6 +-
 .../cabal2nix-unstable/hackage-db.nix         |  6 +-
 .../cabal2nix-unstable/language-nix.nix       |  6 +-
 .../haskell-modules/hackage-packages.nix      | 61 ++++++++++++-------
 5 files changed, 52 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/haskell-modules/cabal2nix-unstable/cabal2nix.nix b/pkgs/development/haskell-modules/cabal2nix-unstable/cabal2nix.nix
index 5330ee1a2ffd..8e72a9cd0691 100644
--- a/pkgs/development/haskell-modules/cabal2nix-unstable/cabal2nix.nix
+++ b/pkgs/development/haskell-modules/cabal2nix-unstable/cabal2nix.nix
@@ -35,10 +35,10 @@
 }:
 mkDerivation {
   pname = "cabal2nix";
-  version = "2.20.1-unstable-2025-10-25";
+  version = "2.20.1-unstable-2025-10-31";
   src = fetchzip {
-    url = "https://github.com/NixOS/cabal2nix/archive/19800f3819e099dba344001d0d0f5c15698bc793.tar.gz";
-    sha256 = "02zxw06d5c9zh63kra9sx3rfcgb8xqaz77b5za0jxvkjxjl9ysyn";
+    url = "https://github.com/NixOS/cabal2nix/archive/e89ec9afd5d6fd8a86e8514fb4406b2adf0783ab.tar.gz";
+    sha256 = "06mdyjy5yds5g51mby4n1jz3r32a24lnba61l0vjm707nzp31r9z";
   };
   postUnpack = "sourceRoot+=/cabal2nix; echo source root reset to $sourceRoot";
   isLibrary = true;
diff --git a/pkgs/development/haskell-modules/cabal2nix-unstable/distribution-nixpkgs.nix b/pkgs/development/haskell-modules/cabal2nix-unstable/distribution-nixpkgs.nix
index bc4d075133cc..aec2e430ae4e 100644
--- a/pkgs/development/haskell-modules/cabal2nix-unstable/distribution-nixpkgs.nix
+++ b/pkgs/development/haskell-modules/cabal2nix-unstable/distribution-nixpkgs.nix
@@ -18,10 +18,10 @@
 }:
 mkDerivation {
   pname = "distribution-nixpkgs";
-  version = "1.7.1.1-unstable-2025-10-25";
+  version = "1.7.1.1-unstable-2025-10-31";
   src = fetchzip {
-    url = "https://github.com/NixOS/cabal2nix/archive/19800f3819e099dba344001d0d0f5c15698bc793.tar.gz";
-    sha256 = "02zxw06d5c9zh63kra9sx3rfcgb8xqaz77b5za0jxvkjxjl9ysyn";
+    url = "https://github.com/NixOS/cabal2nix/archive/e89ec9afd5d6fd8a86e8514fb4406b2adf0783ab.tar.gz";
+    sha256 = "06mdyjy5yds5g51mby4n1jz3r32a24lnba61l0vjm707nzp31r9z";
   };
   postUnpack = "sourceRoot+=/distribution-nixpkgs; echo source root reset to $sourceRoot";
   enableSeparateDataOutput = true;
diff --git a/pkgs/development/haskell-modules/cabal2nix-unstable/hackage-db.nix b/pkgs/development/haskell-modules/cabal2nix-unstable/hackage-db.nix
index 57ec546c349a..34cb94b054c7 100644
--- a/pkgs/development/haskell-modules/cabal2nix-unstable/hackage-db.nix
+++ b/pkgs/development/haskell-modules/cabal2nix-unstable/hackage-db.nix
@@ -17,10 +17,10 @@
 }:
 mkDerivation {
   pname = "hackage-db";
-  version = "2.1.3-unstable-2025-10-25";
+  version = "2.1.3-unstable-2025-10-31";
   src = fetchzip {
-    url = "https://github.com/NixOS/cabal2nix/archive/19800f3819e099dba344001d0d0f5c15698bc793.tar.gz";
-    sha256 = "02zxw06d5c9zh63kra9sx3rfcgb8xqaz77b5za0jxvkjxjl9ysyn";
+    url = "https://github.com/NixOS/cabal2nix/archive/e89ec9afd5d6fd8a86e8514fb4406b2adf0783ab.tar.gz";
+    sha256 = "06mdyjy5yds5g51mby4n1jz3r32a24lnba61l0vjm707nzp31r9z";
   };
   postUnpack = "sourceRoot+=/hackage-db; echo source root reset to $sourceRoot";
   isLibrary = true;
diff --git a/pkgs/development/haskell-modules/cabal2nix-unstable/language-nix.nix b/pkgs/development/haskell-modules/cabal2nix-unstable/language-nix.nix
index 172b7d93d0d1..4bb491849207 100644
--- a/pkgs/development/haskell-modules/cabal2nix-unstable/language-nix.nix
+++ b/pkgs/development/haskell-modules/cabal2nix-unstable/language-nix.nix
@@ -13,10 +13,10 @@
 }:
 mkDerivation {
   pname = "language-nix";
-  version = "2.3.0-unstable-2025-10-25";
+  version = "2.3.0-unstable-2025-10-31";
   src = fetchzip {
-    url = "https://github.com/NixOS/cabal2nix/archive/19800f3819e099dba344001d0d0f5c15698bc793.tar.gz";
-    sha256 = "02zxw06d5c9zh63kra9sx3rfcgb8xqaz77b5za0jxvkjxjl9ysyn";
+    url = "https://github.com/NixOS/cabal2nix/archive/e89ec9afd5d6fd8a86e8514fb4406b2adf0783ab.tar.gz";
+    sha256 = "06mdyjy5yds5g51mby4n1jz3r32a24lnba61l0vjm707nzp31r9z";
   };
   postUnpack = "sourceRoot+=/language-nix; echo source root reset to $sourceRoot";
   libraryHaskellDepends = [
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index ed73601da688..7007e17a9130 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -479579,27 +479579,46 @@ self: {
     }
   ) { };
 
-  nix-paths = callPackage (
-    {
-      mkDerivation,
-      base,
-      nix,
-      process,
-    }:
-    mkDerivation {
-      pname = "nix-paths";
-      version = "1.0.1";
-      sha256 = "1y09wl1ihxmc9p926g595f70pdcsx78r3q5n5rna23lpq8xicdxb";
-      libraryHaskellDepends = [
-        base
-        process
-      ];
-      libraryToolDepends = [ nix ];
-      description = "Knowledge of Nix's installation directories";
-      license = lib.licenses.bsd3;
-      maintainers = [ lib.maintainers.peti ];
-    }
-  ) { };
+  nix-paths =
+    callPackage
+      (
+        {
+          mkDerivation,
+          base,
+          nix-build,
+          nix-env,
+          nix-hash,
+          nix-instantiate,
+          nix-store,
+          process,
+        }:
+        mkDerivation {
+          pname = "nix-paths";
+          version = "1.0.1";
+          sha256 = "1y09wl1ihxmc9p926g595f70pdcsx78r3q5n5rna23lpq8xicdxb";
+          libraryHaskellDepends = [
+            base
+            process
+          ];
+          libraryToolDepends = [
+            nix-build
+            nix-env
+            nix-hash
+            nix-instantiate
+            nix-store
+          ];
+          description = "Knowledge of Nix's installation directories";
+          license = lib.licenses.bsd3;
+          maintainers = [ lib.maintainers.peti ];
+        }
+      )
+      {
+        nix-build = null;
+        nix-env = null;
+        nix-hash = null;
+        nix-instantiate = null;
+        nix-store = null;
+      };
 
   nix-serve-ng = callPackage (
     {
