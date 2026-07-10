From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] rPackages.{exactextractr,fRLR}: add comment
Date: Fri, 10 Jul 2026 20:14:15 +0000
Message-ID: <540492.patch.2ba7210fb080@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/2ba7210fb0803ae310ab80e692251e765f83c791
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 6ea75c12e3bf..ce294216a789 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -598,8 +598,8 @@ let
     diversitree = [ pkgs.gsl ]; # for gsl-config
     dynr = [ pkgs.gsl ]; # for gsl-config
     eaf = [ pkgs.gsl ]; # for gsl-config
-    exactextractr = [ pkgs.geos ];
-    fRLR = [ pkgs.gsl ];
+    exactextractr = [ pkgs.geos ]; # for geos-config
+    fRLR = [ pkgs.gsl ]; # for gsl-config
     fangs = with pkgs; [
       cargo
       rustc
