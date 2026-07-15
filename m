From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rPackages: prune packagesToSkipCheck
Date: Wed, 15 Jul 2026 20:44:50 +0000
Message-ID: <542356.patch.5e3a5298b1a6@nixpkgs.nixlore.dev>
In-Reply-To: <542356@nixpkgs.nixlore.dev>
References: <542356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542356/commits/5e3a5298b1a68a28fea7cb64008587da8e7594fc
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 78cb4ebc1502..533648320e6b 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1778,6 +1778,7 @@ let
     "PKbioanalysis"
     "PSCBS"
     "Patterns"
+    "PhIPData"
     "Quartet"
     "RKorAPClient"
     "R_cache"
@@ -1842,15 +1843,9 @@ let
 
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
