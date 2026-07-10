From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] rPackages.{hSDM,hgwrr}: add comment
Date: Fri, 10 Jul 2026 20:14:29 +0000
Message-ID: <540492.patch.7e1367020575@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/7e1367020575d8598add03ed17ff1d26726b3429
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 242629cc190e..46b5a8012dd0 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -646,14 +646,14 @@ let
       cargo
       rustc
     ];
-    hSDM = [ pkgs.gsl ];
+    hSDM = [ pkgs.gsl ]; # for gsl-config
     harbinger = [ pkgs.glibcLocales ];
     heck = with pkgs; [
       cargo
       rustc
     ];
     hellorust = [ pkgs.cargo ];
-    hgwrr = [ pkgs.gsl ];
+    hgwrr = [ pkgs.gsl ]; # for gsl-config
     highs = [
       pkgs.which
       pkgs.cmake
