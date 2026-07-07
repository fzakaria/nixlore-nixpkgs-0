From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/47] rPackages.{BayesPET,GapAnalysis}: fix build
Date: Tue, 07 Jul 2026 15:56:49 +0000
Message-ID: <539315.patch.28a7542ca225@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315/commits/28a7542ca22586235fdc8cf1dc5585b31453dffc
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 7437b3a41353..dc67b8ae8b22 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -397,6 +397,7 @@ let
 
   packagesWithRDepends = {
     # keep-sorted start block=yes
+    BayesPET = [ self.rstantools ];
     TriDimRegression = [ self.rstantools ];
     bayesdfa = [ self.rstantools ];
     bbmix = [ self.rstantools ];
@@ -1871,6 +1872,7 @@ let
     "DiceView"
     "EstMix"
     "GNOSIS"
+    "GapAnalysis"
     "MSnID"
     "OmnipathR"
     "PCRA"
