From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.{BayesPET,GapAnalysis}: fix build
Date: Tue, 21 Jul 2026 16:06:01 +0000
Message-ID: <544264.patch.48a1a2218e26@nixpkgs.nixlore.dev>
In-Reply-To: <544264@nixpkgs.nixlore.dev>
References: <544264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544264/commits/48a1a2218e26585f4ac073719e00e3a6604c776e
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index a7c093f2200c..862ecd8391fb 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -397,6 +397,7 @@ let
 
   packagesWithRDepends = {
     # keep-sorted start block=yes
+    BayesPET = [ self.rstantools ];
     TriDimRegression = [ self.rstantools ];
     bayesdfa = [ self.rstantools ];
     bbmix = [ self.rstantools ];
@@ -1809,6 +1810,7 @@ let
     "DiceView"
     "EstMix"
     "GNOSIS"
+    "GapAnalysis"
     "MSnID"
     "OmnipathR"
     "PCRA"
