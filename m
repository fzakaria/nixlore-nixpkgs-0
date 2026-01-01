From: "Ai-Ya-Ya" <spg2500@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] haskellPackages.reanimate{,-svg}: add Ai-Ya-Ya as maintainer
Date: Thu, 01 Jan 2026 15:30:23 +0000
Message-ID: <475922.patch.4b7174296d59@nixpkgs.nixlore.dev>
In-Reply-To: <475922@nixpkgs.nixlore.dev>
References: <475922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475922/commits/4b7174296d5929928e666f05a4b25bcd3b6fd37b
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml        | 3 +++
 pkgs/development/haskell-modules/hackage-packages.nix          | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 7aa716d6ce31..dbe9d2a8223a 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -127,6 +127,9 @@ extra-packages:
 
 # keep-sorted start skip_lines=1 case=no
 package-maintainers:
+  Ai-Ya-Ya:
+    - reanimate
+    - reanimate-svg
   alexfmpe:
     - basic-sop
     - commutative-semigroups
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 19b994b5e9c1..dc64bf115c4b 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -577709,6 +577709,7 @@ self: {
       ];
       description = "Animation library based on SVGs";
       license = lib.licenses.publicDomain;
+      maintainers = [ lib.maintainers.Ai-Ya-Ya ];
     }
   ) { };
 
@@ -577789,6 +577790,7 @@ self: {
       ];
       description = "SVG file loader and serializer";
       license = lib.licensesSpdx."BSD-3-Clause";
+      maintainers = [ lib.maintainers.Ai-Ya-Ya ];
     }
   ) { };
 
