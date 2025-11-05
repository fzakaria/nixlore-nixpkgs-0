From: "detroyejr" <detroyejr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.RcppDPR: fix build
Date: Wed, 05 Nov 2025 02:39:11 +0000
Message-ID: <458699.patch.d18d8bad340c@nixpkgs.nixlore.dev>
In-Reply-To: <458699@nixpkgs.nixlore.dev>
References: <458699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458699/commits/d18d8bad340c79a47fb7d37c23e2aebb260a3ef0
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4df2ec6c11d9..a14d5bd07d23 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -691,6 +691,7 @@ let
     rapport = [ pkgs.which ];
     rcdd = [ pkgs.gmp.dev ];
     RcppCNPy = [ pkgs.zlib.dev ];
+    RcppDPR = [ pkgs.gsl ];
     RcppGSL = [ pkgs.gsl ];
     RcppZiggurat = [ pkgs.gsl ];
     reprex = [ pkgs.which ];
