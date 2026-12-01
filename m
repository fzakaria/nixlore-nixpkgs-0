From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/87] rocqPackages.mathcomp-analysis: 1.19.0 -> 1.20.0
Date: Tue, 01 Dec 2026 15:28:41 +0000
Message-ID: <596149.patch.f28d9416a5fb@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/f28d9416a5fb71ede404e79deeef3d1d5e5274cf
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/mathcomp-analysis/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/rocq-modules/mathcomp-analysis/default.nix b/pkgs/development/rocq-modules/mathcomp-analysis/default.nix
index 27aec72a965c..c4a912898fc5 100644
--- a/pkgs/development/rocq-modules/mathcomp-analysis/default.nix
+++ b/pkgs/development/rocq-modules/mathcomp-analysis/default.nix
@@ -16,6 +16,7 @@ let
   repo = "analysis";
   owner = "math-comp";
 
+  release."1.20.0".hash = "sha256-ieRz6XyY+mV9JR31dabvBhhq4ks1YuewBoXLp61Tl7Y=";
   release."1.19.0".hash = "sha256-QNTvMYmjuBb4P4uTYE2ihJJgPGAcdaH/n3YVjYUhglg=";
   release."1.18.0".hash = "sha256-286G/C2n6ZQC4Xn/R7UfMW7scTADYh42Bo36416PUsw=";
   release."1.16.0".hash = "sha256-L0dCbxEqxI8rFv6OOEoIT/U3GKX37ageU9yw2H6hrWY=";
@@ -63,6 +64,7 @@ let
     lib.switch
       [ rocq-core.rocq-version mathcomp.version ]
       [
+        (case (range "9.1" "9.3") (range "2.6.0" "2.6.0") "1.20.0")
         (case (range "9.0" "9.3") (range "2.6.0" "2.6.0") "1.19.0")
         (case (range "9.0" "9.3") (range "2.6.0" "2.6.0") "1.18.0")
         (case (range "9.0" "9.3") (range "2.4.0" "2.6.0") "1.16.0")
