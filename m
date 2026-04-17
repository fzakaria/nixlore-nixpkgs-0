From: "Ai-Ya-Ya" <spg2500@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/73] haskellPackages.{beam-duckdb,duckdb-{ffi,simple}}: add Ai-Ya-Ya as maintainer
Date: Fri, 17 Apr 2026 12:28:52 +0000
Message-ID: <510883.patch.21ef12e92e0d@nixpkgs.nixlore.dev>
In-Reply-To: <510883@nixpkgs.nixlore.dev>
References: <510883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510883/commits/21ef12e92e0d259a7b0e4c3453ac0e3a05b2946c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml        | 3 +++
 pkgs/development/haskell-modules/hackage-packages.nix          | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 9bcbcae3953c..578df8c43c5b 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -129,6 +129,9 @@ extra-packages:
 # keep-sorted start skip_lines=1 case=no
 package-maintainers:
   Ai-Ya-Ya:
+    - beam-duckdb
+    - duckdb-ffi
+    - duckdb-simple
     - reanimate
     - reanimate-svg
   alexfmpe:
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index aadc4db8eb79..60d9ca977346 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -101909,6 +101909,7 @@ self: {
       description = "DuckDB backend for Beam";
       license = lib.meta.getLicenseFromSpdxId "MIT";
       hydraPlatforms = lib.platforms.none;
+      maintainers = [ lib.maintainers.Ai-Ya-Ya ];
     }
   ) { };
 
@@ -209553,6 +209554,7 @@ self: {
       ];
       description = "Haskell FFI bindings for DuckDB";
       license = lib.meta.getLicenseFromSpdxId "MPL-2.0";
+      maintainers = [ lib.maintainers.Ai-Ya-Ya ];
     }
   ) { inherit (pkgs) duckdb; };
 
@@ -209640,6 +209642,7 @@ self: {
       ];
       description = "Haskell FFI bindings for DuckDB";
       license = lib.meta.getLicenseFromSpdxId "MPL-2.0";
+      maintainers = [ lib.maintainers.Ai-Ya-Ya ];
     }
   ) { };
 
