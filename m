From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/42] rPackages.nloptr: fix dependencies
Date: Thu, 09 Jul 2026 14:49:41 +0000
Message-ID: <540016.patch.69fbf4f0d390@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/69fbf4f0d390cb37b461bba97c89831e053086b8
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 20ade90c7a74..b4853dab9564 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -688,10 +688,7 @@ let
     ];
     ncdf4 = [ pkgs.netcdf ];
     neojags = [ pkgs.jags ];
-    nloptr = with pkgs; [
-      nlopt
-      pkg-config
-    ];
+    nloptr = [ pkgs.pkg-config ];
     n1qn1 = [ pkgs.gfortran ];
     odbc = [ pkgs.unixodbc ];
     opencv = [ pkgs.pkg-config ];
@@ -1283,6 +1280,7 @@ let
     ];
     magick = [ pkgs.pkg-config ];
     mwaved = [ pkgs.pkg-config ];
+    nloptr = [ pkgs.nlopt ];
     odbc = [ pkgs.pkg-config ];
     openssl = [ pkgs.pkg-config ];
     otelsdk = with pkgs; [
