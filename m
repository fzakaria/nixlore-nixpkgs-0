From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/47] rPackages.sundialr: fix build
Date: Tue, 07 Jul 2026 15:56:39 +0000
Message-ID: <539315.patch.3c5a75f40e60@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315/commits/3c5a75f40e60a8881c37ccf406ab718983009504
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 347d3e7c762d..09b3051844c1 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -861,6 +861,7 @@ let
     string2path = [ pkgs.cargo ];
     stringfish = [ pkgs.pkg-config ];
     stringi = [ pkgs.pkg-config ];
+    sundialr = [ pkgs.cmake ];
     survSNP = [ pkgs.gsl ]; # for gsl-config
     surveyvoi = [ pkgs.pkg-config ];
     symbolicQspray = [ pkgs.pkg-config ];
@@ -1584,6 +1585,7 @@ let
     stringfish = [ pkgs.pcre2 ];
     stringi = [ pkgs.icu74 ];
     stsm = [ pkgs.gsl ];
+    sundialr = [ pkgs.sundials ];
     surveyvoi = with pkgs; [
       gmp
       mpfr
