From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.sundialr: fix build
Date: Sun, 19 Jul 2026 22:37:14 +0000
Message-ID: <543642.patch.f308b3305e10@nixpkgs.nixlore.dev>
In-Reply-To: <543642@nixpkgs.nixlore.dev>
References: <543642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543642/commits/f308b3305e1084bffeecb9eccca7526b3d110d17
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 098ab6a0ac9a..8542ab98d2c5 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -853,6 +853,7 @@ let
     string2path = [ pkgs.cargo ];
     stringfish = [ pkgs.pkg-config ];
     stringi = [ pkgs.pkg-config ];
+    sundialr = [ pkgs.cmake ];
     survSNP = [ pkgs.gsl ]; # for gsl-config
     surveyvoi = [ pkgs.pkg-config ];
     symbolicQspray = [ pkgs.pkg-config ];
@@ -1576,6 +1577,7 @@ let
     stringfish = [ pkgs.pcre2 ];
     stringi = [ pkgs.icu74 ];
     stsm = [ pkgs.gsl ];
+    sundialr = [ pkgs.sundials ];
     surveyvoi = with pkgs; [
       gmp.dev
       mpfr.dev
