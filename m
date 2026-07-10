From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] rPackages.{dynr,eaf}: add comment
Date: Fri, 10 Jul 2026 20:14:14 +0000
Message-ID: <540492.patch.c734ad7050f0@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/c734ad7050f0f5b1eb1c9585d50598c330caea84
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 6a1497ad9278..6ea75c12e3bf 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -596,8 +596,8 @@ let
     ];
     diseq = [ pkgs.gsl ]; # for gsl-config
     diversitree = [ pkgs.gsl ]; # for gsl-config
-    dynr = [ pkgs.gsl ];
-    eaf = [ pkgs.gsl ];
+    dynr = [ pkgs.gsl ]; # for gsl-config
+    eaf = [ pkgs.gsl ]; # for gsl-config
     exactextractr = [ pkgs.geos ];
     fRLR = [ pkgs.gsl ];
     fangs = with pkgs; [
