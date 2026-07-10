From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] rPackages.Bayes{Change,SAE,VarSel}: fix dependencies
Date: Fri, 10 Jul 2026 20:12:53 +0000
Message-ID: <540492.patch.0fd413c7e976@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/0fd413c7e976363bcaa169df1429dcaa68d620cd
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index cd2be5fac511..af2224568df3 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -416,9 +416,6 @@ let
   packagesWithNativeBuildInputs = {
     # keep-sorted start block=yes
     Apollonius = [ pkgs.pkg-config ];
-    BayesChange = [ pkgs.gsl ];
-    BayesSAE = [ pkgs.gsl ];
-    BayesVarSel = [ pkgs.gsl ];
     BayesXsrc = with pkgs; [
       readline.dev
       ncurses
@@ -1085,6 +1082,9 @@ let
       which
     ];
     BNSP = [ pkgs.gsl ];
+    BayesChange = [ pkgs.gsl ];
+    BayesSAE = [ pkgs.gsl ];
+    BayesVarSel = [ pkgs.gsl ];
     BigDataStatMeth = [ pkgs.zlib ];
     CBN2Path = [ pkgs.gsl ];
     CLVTools = [ pkgs.gsl ];
