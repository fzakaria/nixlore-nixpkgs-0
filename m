From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] rPackages.SemiCompRisks: fix dependencies
Date: Fri, 10 Jul 2026 20:13:51 +0000
Message-ID: <540492.patch.d50513705ea0@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/d50513705ea0ea35fb8e5b7ac679c113b1a6d826
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index e38e53eb8abe..a89512810662 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -494,7 +494,6 @@ let
       cargo
       rustc
     ];
-    SemiCompRisks = [ pkgs.gsl ];
     SimInf = [ pkgs.gsl ];
     SuperGauss = [ pkgs.pkg-config ];
     SymTS = [ pkgs.gsl ];
@@ -1173,6 +1172,7 @@ let
     ];
     SLmetrics = [ pkgs.zlib.dev ];
     SPARSEMODr = [ pkgs.gsl ];
+    SemiCompRisks = [ pkgs.gsl ];
     ShortRead = [ pkgs.zlib ];
     Signac = [ pkgs.zlib.dev ];
     SuperGauss = [ pkgs.fftw ];
