From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/42] rPackages.stringi: fix dependencies, pin icu
Date: Thu, 09 Jul 2026 14:49:49 +0000
Message-ID: <540016.patch.9b68184c9e1a@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/9b68184c9e1a89fb408c867a25e5ebcd909fbe25
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 7ccf41d5c574..8b58f64aeaf9 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -946,7 +946,7 @@ let
     spate = [ pkgs.fftw.dev ];
     ssanv = [ pkgs.proj ];
     stsm = [ pkgs.gsl ];
-    stringi = [ pkgs.icu.dev ];
+    stringi = [ pkgs.pkg-config ];
     parseLatex = [ pkgs.icu.dev ];
     survSNP = [ pkgs.gsl ];
     svglite = [ pkgs.libpng.dev ];
@@ -1306,7 +1306,7 @@ let
     ];
     showtext = [ pkgs.pkg-config ];
     spate = [ pkgs.pkg-config ];
-    stringi = [ pkgs.pkg-config ];
+    stringi = [ pkgs.icu74 ];
     SynExtend = [ pkgs.zlib.dev ];
     sysfonts = with pkgs; [
       zlib
