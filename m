From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/68] haskellPackages: update list of transitively broken packages
Date: Sat, 10 Jan 2026 16:29:12 +0000
Message-ID: <478767.patch.e7136c1529ad@nixpkgs.nixlore.dev>
In-Reply-To: <478767@nixpkgs.nixlore.dev>
References: <478767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478767/commits/e7136c1529adda9f1ca56f2b19a85b4d86c7191f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/transitive-broken.yaml            | 2 --
 pkgs/development/haskell-modules/hackage-packages.nix           | 2 --
 2 files changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 23542585d80c..f4d282280474 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -2702,7 +2702,6 @@ dont-distribute-packages:
  - ports
  - poseidon
  - poseidon-postgis
- - postgres-websockets
  - postgresql-common-persistent
  - postgresql-pure
  - postgresql-simple-ltree
@@ -2711,7 +2710,6 @@ dont-distribute-packages:
  - postgresql-tx-query
  - postgresql-tx-squeal
  - postgresql-tx-squeal-compat-simple
- - postgrest
  - postmark
  - potoki
  - potoki-cereal
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 564f64b115be..848f5b78dee1 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -539912,7 +539912,6 @@ self: {
       ];
       description = "Middleware to map LISTEN/NOTIFY messages to Websockets";
       license = lib.licensesSpdx."BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "postgres-websockets";
       maintainers = [ lib.maintainers.wolfgangwalther ];
     }
@@ -542165,7 +542164,6 @@ self: {
       ];
       description = "REST API for any Postgres database";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "postgrest";
       maintainers = [ lib.maintainers.wolfgangwalther ];
     }
