From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] rPackages.Rlibeemd: fix dependencies
Date: Fri, 10 Jul 2026 20:13:45 +0000
Message-ID: <540492.patch.2138b4c52fcc@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/2138b4c52fcca915b3e63917ad096a797a40774c
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 0b69a162cd6a..0b21debf7e4e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -478,7 +478,7 @@ let
       pcre.dev
     ];
     Rigraphlib = [ pkgs.cmake ];
-    Rlibeemd = [ pkgs.gsl ];
+    Rlibeemd = [ pkgs.gsl ]; # for gsl-config
     Rmpfr = with pkgs; [
       gmp
       mpfr.dev
@@ -1149,6 +1149,7 @@ let
       xz
       zlib
     ];
+    Rlibeemd = [ pkgs.gsl ];
     RmecabKo = [ pkgs.mecab ];
     Rmmquant = [ pkgs.zlib.dev ];
     RoBMA = [ pkgs.jags ];
