From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] rPackages.{RDieHarder,RJMCMCNucleosomes}: add comment
Date: Fri, 10 Jul 2026 20:13:30 +0000
Message-ID: <540492.patch.cb18727baaa3@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/cb18727baaa35ece09eeb724c205028605c7302c
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3e24c57ef841..8794553ff29c 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -437,9 +437,9 @@ let
     R2SWF = [ pkgs.pkg-config ];
     RAppArmor = [ pkgs.pkg-config ];
     RCurl = [ pkgs.curl ]; # for curl-config
-    RDieHarder = [ pkgs.gsl ];
+    RDieHarder = [ pkgs.gsl ]; # for gsl-config
     RGtk2 = [ pkgs.pkg-config ];
-    RJMCMCNucleosomes = [ pkgs.gsl ];
+    RJMCMCNucleosomes = [ pkgs.gsl ]; # for gsl-config
     RMySQL = with pkgs; [
       zlib
       libmysqlclient
