From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.*: add myself as maintainer for several tooling packages
Date: Mon, 28 Sep 2026 19:55:55 +0000
Message-ID: <567999.patch.e5b6d8f3e1a8@nixpkgs.nixlore.dev>
In-Reply-To: <567999@nixpkgs.nixlore.dev>
References: <567999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567999/commits/e5b6d8f3e1a8007568765bd5eaf9357fc9a4c967
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/main.yaml       |  6 +++++
 .../haskell-modules/hackage-packages.nix      | 26 +++++++++++++++----
 2 files changed, 27 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 6c547959c8bd..30eb36c295d5 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -121,7 +121,10 @@ package-maintainers:
   alexfmpe:
     - basic-sop
     - commutative-semigroups
+    - eventlog2html
     - generics-sop
+    - ghc-debug-brick
+    - ghc-debug-stub
     - ghcide
     - ghcjs-base
     - ghcjs-dom
@@ -144,14 +147,17 @@ package-maintainers:
     - lsp-test
     - lsp-types
     - monoidal-containers
+    - niv
     - proto-lens-arbitrary
     - proto3-suite
     - proto3-wire
     - records-sop
     - th-abstraction
+    - threadscope
     - universe
     - universe-some
     - warp
+    - weeder
   artem:
     - BNFC-meta
     - alex-meta
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index d119b1567ce7..5d8694ac6f6d 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -229345,7 +229345,10 @@ self: {
       description = "Visualise an eventlog";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
       mainProgram = "eventlog2html";
-      maintainers = [ lib.maintainers.maralorn ];
+      maintainers = [
+        lib.maintainers.alexfmpe
+        lib.maintainers.maralorn
+      ];
     }
   ) { };
 
@@ -266587,7 +266590,10 @@ self: {
       description = "A simple TUI using ghc-debug";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
       mainProgram = "ghc-debug-brick";
-      maintainers = [ lib.maintainers.maralorn ];
+      maintainers = [
+        lib.maintainers.alexfmpe
+        lib.maintainers.maralorn
+      ];
     }
   ) { };
 
@@ -266742,7 +266748,10 @@ self: {
       ];
       description = "Functions for instrumenting your application so the heap can be analysed with ghc-debug-common";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
-      maintainers = [ lib.maintainers.maralorn ];
+      maintainers = [
+        lib.maintainers.alexfmpe
+        lib.maintainers.maralorn
+      ];
     }
   ) { };
 
@@ -500427,6 +500436,7 @@ self: {
       description = "Easy dependency management for Nix projects";
       license = lib.meta.getLicenseFromSpdxId "MIT";
       mainProgram = "niv";
+      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -709545,7 +709555,10 @@ self: {
       description = "A graphical tool for profiling parallel Haskell programs";
       license = lib.licenses.bsd3;
       mainProgram = "threadscope";
-      maintainers = [ lib.maintainers.maralorn ];
+      maintainers = [
+        lib.maintainers.alexfmpe
+        lib.maintainers.maralorn
+      ];
     }
   ) { };
 
@@ -761221,7 +761234,10 @@ self: {
       description = "Detect dead code";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
       mainProgram = "weeder";
-      maintainers = [ lib.maintainers.maralorn ];
+      maintainers = [
+        lib.maintainers.alexfmpe
+        lib.maintainers.maralorn
+      ];
     }
   ) { };
 
