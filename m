From: "Ivet Galabova" <galabovaa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] haskellPackages.highs-lp: add galabovaa and thielema as maintainers
Date: Sat, 21 Nov 2026 12:31:55 +0000
Message-ID: <591265.patch.45fae787a1cf@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/45fae787a1cf30cc77c4ba51a8a95f9540013196
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml       | 3 +++
 pkgs/development/haskell-modules/hackage-packages.nix         | 4 ++++
 2 files changed, 7 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 3197f6ce5f6b..2200d5eaf050 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -209,6 +209,8 @@ package-maintainers:
     - tlynx
   erictapen:
     - hakyll
+  galabovaa:
+    - highs-lp
   gridaphobe:
     - located-base
   iblech:
@@ -481,6 +483,7 @@ package-maintainers:
     - gnuplot
     - group-by-date
     - guarded-allocation
+    - highs-lp
     - iff
     - interpolation
     - jack
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index a092f146ed52..63ff3dca5458 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -339972,6 +339972,10 @@ self: {
       ];
       description = "Linear Programming using HiGHS and comfort-array";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      maintainers = [
+        lib.maintainers.galabovaa
+        lib.maintainers.thielema
+      ];
     }
   ) { inherit (pkgs) highs; };
 
