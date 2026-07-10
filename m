From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] rPackages.frailtyMMpen: fix dependencies
Date: Fri, 10 Jul 2026 20:14:20 +0000
Message-ID: <540492.patch.5d5f5ff22557@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/5d5f5ff225571493382db223d2033506c4265ffc
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index a6029d3034bb..e2281f93a734 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -621,7 +621,7 @@ let
     ];
     flint = [ pkgs.pkg-config ];
     flowPeaks = [ pkgs.gsl ]; # for gsl-config
-    frailtyMMpen = [ pkgs.gsl ];
+    frailtyMMpen = [ pkgs.gsl ]; # for gsl-config
     fru = with pkgs; [
       cargo
       rustc
@@ -1278,6 +1278,7 @@ let
       flint
     ];
     flowWorkspace = [ pkgs.zlib.dev ];
+    frailtyMMpen = [ pkgs.gsl ];
     fs = [ pkgs.libuv ];
     gaston = with pkgs; [ zlib.dev ];
     gdalcubes = with pkgs; [
