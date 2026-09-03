From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.mathcomp-analysis: 1.16.0 -> 1.18.0
Date: Thu, 03 Sep 2026 06:58:31 +0000
Message-ID: <559406.patch.bacbcb40806d@nixpkgs.nixlore.dev>
In-Reply-To: <559406@nixpkgs.nixlore.dev>
References: <559406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559406/commits/bacbcb40806dc66bbf58ee49c7c4b57a73f618b1
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/mathcomp-analysis/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/rocq-modules/mathcomp-analysis/default.nix b/pkgs/development/rocq-modules/mathcomp-analysis/default.nix
index 10b32be2a9b2..f831aaddec80 100644
--- a/pkgs/development/rocq-modules/mathcomp-analysis/default.nix
+++ b/pkgs/development/rocq-modules/mathcomp-analysis/default.nix
@@ -16,6 +16,7 @@ let
   repo = "analysis";
   owner = "math-comp";
 
+  release."1.18.0".sha256 = "sha256-286G/C2n6ZQC4Xn/R7UfMW7scTADYh42Bo36416PUsw=";
   release."1.16.0".sha256 = "sha256-L0dCbxEqxI8rFv6OOEoIT/U3GKX37ageU9yw2H6hrWY=";
   release."1.14.0".hash = "sha256-FFcfxnF1wtz2e9Rdqu4Wd0rtLW0DYoXswCTji//RSCQ=";
   release."1.13.0".hash = "sha256-nn2gl6cAO93QEdMvLGlB9WAPddQiOdeRtk1pLO+gxII=";
@@ -61,6 +62,7 @@ let
     lib.switch
       [ rocq-core.rocq-version mathcomp.version ]
       [
+        (case (range "9.0" "9.3") (range "2.6.0" "2.6.0") "1.18.0")
         (case (range "9.0" "9.3") (range "2.4.0" "2.6.0") "1.16.0")
         (case (range "8.20" "9.1") (range "2.4.0" "2.5.0") "1.14.0")
         (case (range "8.20" "9.1") (range "2.1.0" "2.4.0") "1.13.0")
