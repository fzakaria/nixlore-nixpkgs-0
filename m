From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/47] rPackages: prune packagesToSkipCheck
Date: Tue, 07 Jul 2026 15:56:24 +0000
Message-ID: <539315.patch.ab4af867cf8e@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315/commits/ab4af867cf8e38f08ed8d0629d5f9597971a6c25
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f0af56ae58d4..21300191e2c6 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1781,6 +1781,7 @@ let
     "PKbioanalysis"
     "PSCBS"
     "Patterns"
+    "PhIPData"
     "Quartet"
     "RKorAPClient"
     "R_cache"
@@ -1845,15 +1846,9 @@ let
 
   packagesToSkipCheck = [
     # keep-sorted start
-    "CTdata" # tries to connect to ExperimentHub
-    "MsDataHub" # tries to connect to ExperimentHub
-    "PhIPData" # tries to download something from a DB
     "ReactomeContentService4R" # tries to connect to Reactome
-    "Rmpi" # tries to run MPI processes
     "coMethDMR" # tries to connect to ExperimentHub
-    "data_table" # fails to rename shared library before check
     "multiMiR" # tries to connect to DB
-    "pbdMPI" # tries to run MPI processes
     "rfaRm" # tries to connect to Ebi
     "snapcount" # tries to connect to snaptron.cs.jhu.edu
     # keep-sorted end
