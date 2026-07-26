From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskellPackages: regenerate hackage-packages.nix
Date: Sun, 26 Jul 2026 10:43:17 +0000
Message-ID: <545908.patch.e83add30666d@nixpkgs.nixlore.dev>
In-Reply-To: <545908@nixpkgs.nixlore.dev>
References: <545908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545908/commits/e83add30666d73922637c3c3cac23a9f5827aeae
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/transitive-broken.yaml     | 9 ++++++++-
 pkgs/development/haskell-modules/hackage-packages.nix    | 9 ++++++++-
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 747b47ddd01c..fa3b7d46559c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -1353,6 +1353,7 @@ dont-distribute-packages:
  - Hashell
  - hashflare
  - hask-home
+ - haskanoid
  - haskdeep
  - haskeem
  - haskell-admin
@@ -1534,6 +1535,7 @@ dont-distribute-packages:
  - hgeometry-combinatorial
  - hgeometry-ipe
  - hgeometry-svg
+ - hgg-analyze-bridge
  - hgithub
  - hiccup
  - hie-core
@@ -2327,6 +2329,7 @@ dont-distribute-packages:
  - monte-carlo
  - moo
  - moo-nad
+ - moonlight-delta
  - morley
  - morley-client
  - morley-prelude
@@ -2959,6 +2962,8 @@ dont-distribute-packages:
  - reheat
  - rel8
  - relative-date
+ - relay-pagination-conformance
+ - relay-pagination-hasql
  - remote-json
  - remote-json-client
  - remote-json-server
@@ -3053,7 +3058,6 @@ dont-distribute-packages:
  - rv
  - s-expression
  - S3
- - safe-coloured-text-layout-gen
  - safe-coupling
  - safe-failure-cme
  - safe-plugins
@@ -3130,6 +3134,7 @@ dont-distribute-packages:
  - secret-sharing
  - secrm
  - sednaDBXML
+ - seihou-cli
  - seitz-symbol
  - SelectSequencesFromMSA
  - selenium-server
@@ -3447,6 +3452,8 @@ dont-distribute-packages:
  - syb-with-class-instances-text
  - SybWidget
  - sydtest-amqp
+ - sydtest-sqitch-postgres
+ - sydtest-sqitch-postgres-persistent
  - sydtest-webdriver-screenshot
  - sydtest-webdriver-yesod
  - sylvia
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 87f6e30e30ee..cd0cde518977 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -309557,6 +309557,7 @@ self: {
       ];
       description = "A breakout game written in Yampa using SDL";
       license = "unknown";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "haskanoid";
     }
   ) { };
@@ -335130,6 +335131,7 @@ self: {
       ];
       description = "Bridge from hanalyze (Hanalyze.Model.HBM.ModelGraph) to hgg DAG rendering";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -477023,6 +477025,7 @@ self: {
       doHaddock = false;
       description = "Boundary-aware delta calculus for Moonlight";
       license = lib.meta.getLicenseFromSpdxId "MIT";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -591042,6 +591045,7 @@ self: {
       ];
       description = "Conformance suite proving no-skip/no-duplicate pagination";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -591093,6 +591097,7 @@ self: {
       ];
       description = "Keyset-pagination engine producing Relay connections from hasql queries";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -605573,7 +605578,6 @@ self: {
       ];
       testToolDepends = [ sydtest-discover ];
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -616146,6 +616150,7 @@ self: {
       doHaddock = false;
       description = "CLI for Seihou project scaffolding";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "seihou";
     }
   ) { };
@@ -682485,6 +682490,7 @@ self: {
       testToolDepends = [ sydtest-discover ];
       description = "A sqitch-on-PostgreSQL companion library for sydtest";
       license = "unknown";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -682531,6 +682537,7 @@ self: {
       testToolDepends = [ sydtest-discover ];
       description = "A sqitch-on-PostgreSQL + persistent companion library for sydtest";
       license = "unknown";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
