From: "ncaq" <ncaq@ncaq.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages: add ncaq as maintainer of packages authored by ncaq
Date: Fri, 13 Nov 2026 04:02:10 +0000
Message-ID: <587499.patch.b01ced99753a@nixpkgs.nixlore.dev>
In-Reply-To: <587499@nixpkgs.nixlore.dev>
References: <587499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587499/commits/b01ced99753a8838c1a8a3c1211e5f4ba2a8ebf7
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am the upstream author of these packages:

- debug-trace-var
- haskell-import-graph
- himari
- homura-stopwatch
- shakespeare-babel
- string-transform
- uniq-deep
- yesod-form-bootstrap4
- yesod-recaptcha2

hackage-packages.nix was regenerated with
maintainers/scripts/haskell/regenerate-hackage-packages.sh --fast.
Unrelated drift it produced (HFuse, libtorch-ffi, lua) was left out,
so only the maintainers lines change.

Assisted-by: Claude Code (claude-fable-5-2)
---
 .../configuration-hackage2nix/main.yaml                | 10 ++++++++++
 pkgs/development/haskell-modules/hackage-packages.nix  |  9 +++++++++
 2 files changed, 19 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 4eaeabbce0da..f4d2e745cfaf 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -373,6 +373,16 @@ package-maintainers:
     - ihp-ide
     - ihp-migrate
     - ihp-postgresql-simple-extra
+  ncaq:
+    - debug-trace-var
+    - haskell-import-graph
+    - himari
+    - homura-stopwatch
+    - shakespeare-babel
+    - string-transform
+    - uniq-deep
+    - yesod-form-bootstrap4
+    - yesod-recaptcha2
   ncfavier:
     - Agda
     - agda2hs
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 6dd45813200e..3e4d7923c657 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -189583,6 +189583,7 @@ self: {
       ];
       description = "You do not have to write variable names twice in Debug.Trace";
       license = lib.licenses.mit;
+      maintainers = [ lib.maintainers.ncaq ];
     }
   ) { };
 
@@ -312315,6 +312316,7 @@ self: {
       license = lib.licenses.mit;
       hydraPlatforms = lib.platforms.none;
       mainProgram = "haskell-import-graph";
+      maintainers = [ lib.maintainers.ncaq ];
       broken = true;
     }
   ) { };
@@ -337884,6 +337886,7 @@ self: {
       description = "A standard library for Haskell as an alternative to rio";
       license = lib.meta.getLicenseFromSpdxId "Apache-2.0";
       hydraPlatforms = lib.platforms.none;
+      maintainers = [ lib.maintainers.ncaq ];
       broken = true;
     }
   ) { };
@@ -348810,6 +348813,7 @@ self: {
       ];
       license = lib.licenses.mit;
       mainProgram = "homura-stopwatch";
+      maintainers = [ lib.maintainers.ncaq ];
     }
   ) { };
 
@@ -629556,6 +629560,7 @@ self: {
       description = "compile es2015";
       license = lib.licenses.publicDomain;
       hydraPlatforms = lib.platforms.none;
+      maintainers = [ lib.maintainers.ncaq ];
       broken = true;
     }
   ) { };
@@ -671965,6 +671970,7 @@ self: {
       ];
       description = "simple and easy haskell string transform wrapper";
       license = lib.licenses.mit;
+      maintainers = [ lib.maintainers.ncaq ];
     }
   ) { };
 
@@ -728226,6 +728232,7 @@ self: {
       description = "uniq-deep";
       license = lib.licenses.mit;
       mainProgram = "uniq-deep";
+      maintainers = [ lib.maintainers.ncaq ];
     }
   ) { };
 
@@ -773953,6 +773960,7 @@ self: {
       ];
       description = "renderBootstrap4";
       license = lib.licenses.mit;
+      maintainers = [ lib.maintainers.ncaq ];
     }
   ) { };
 
@@ -775604,6 +775612,7 @@ self: {
       ];
       description = "yesod recaptcha2";
       license = lib.licenses.mit;
+      maintainers = [ lib.maintainers.ncaq ];
     }
   ) { };
 
