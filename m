From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.HiSpaR: add missing dep
Date: Fri, 17 Jul 2026 01:27:15 +0000
Message-ID: <542771.patch.a205ea600bfd@nixpkgs.nixlore.dev>
In-Reply-To: <542771@nixpkgs.nixlore.dev>
References: <542771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542771/commits/a205ea600bfdfe4a9d8465037ffc0dbf80d103ac
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4b1c9c346888..99a3a757dcd9 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -987,6 +987,7 @@ let
     HiCDCPlus = [ pkgs.zlib.dev ];
     HiCParser = [ pkgs.zlib ];
     HiCseg = [ pkgs.gsl ];
+    HiSpaR = [ pkgs.armadillo ];
     HilbertVisGUI = [ pkgs.gtkmm2.dev ];
     KFKSDS = [ pkgs.gsl ];
     KSgeneral = [ pkgs.fftw.dev ];
