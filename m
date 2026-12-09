From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rPackages.BamScale: add missing build inputs
Date: Wed, 09 Dec 2026 22:04:59 +0000
Message-ID: <600046.patch.9ee0d816f030@nixpkgs.nixlore.dev>
In-Reply-To: <600046@nixpkgs.nixlore.dev>
References: <600046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600046/commits/9ee0d816f0307a3da42695365acc809ec8807007
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 6585570e6f01..091f28de4cd5 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1233,6 +1233,10 @@ let
       which
     ];
     BNSP = [ pkgs.gsl ];
+    BamScale = with pkgs; [
+      zlib
+      llvmPackages.openmp
+    ];
     BayesChange = [ pkgs.gsl ];
     BayesSAE = [ pkgs.gsl ];
     BayesVarSel = [ pkgs.gsl ];
