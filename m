From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rPackages.{FactoMineR,pander}: remove extra RDepends
Date: Thu, 16 Jul 2026 12:39:04 +0000
Message-ID: <542562.patch.3b0cf515b44c@nixpkgs.nixlore.dev>
In-Reply-To: <542562@nixpkgs.nixlore.dev>
References: <542562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542562/commits/3b0cf515b44c0406c245aa6999b107c3f768ab82
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 761d3dc0431f..8a7da831ee9e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -397,14 +397,12 @@ let
 
   packagesWithRDepends = {
     # keep-sorted start block=yes
-    FactoMineR = [ self.car ];
     TriDimRegression = [ self.rstantools ];
     bayesdfa = [ self.rstantools ];
     bbmix = [ self.rstantools ];
     disbayes = [ self.rstantools ];
     gastempt = [ self.rstantools ];
     interactiveDisplay = [ self.BiocManager ];
-    pander = [ self.codetools ];
     pliman = [ self.EBImage ];
     rmsb = [ self.rstantools ];
     spectralGraphTopology = [ self.CVXR ];
