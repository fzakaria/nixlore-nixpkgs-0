From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] rPackages.Rcpp{DPR,GSL}: fix dependencies
Date: Fri, 10 Jul 2026 20:13:41 +0000
Message-ID: <540492.patch.e253399bfd37@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/e253399bfd37e329959dbae029a0d1ce6cf7a6c9
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3192a3507519..1d96778b1d6d 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -453,8 +453,8 @@ let
       pkg-config
       pcre2 # for pcre2-config
     ];
-    RcppDPR = [ pkgs.gsl ];
-    RcppGSL = [ pkgs.gsl ];
+    RcppDPR = [ pkgs.gsl ]; # for gsl-config via RcppGSL
+    RcppGSL = [ pkgs.gsl ]; # for gsl-config
     RcppMeCab = [ pkgs.pkg-config ];
     RcppPlanc = with pkgs; [
       which
