From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/42] rPackages.spate: fix dependencies
Date: Thu, 09 Jul 2026 14:49:50 +0000
Message-ID: <540016.patch.5b199254c142@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/5b199254c142f277cb155cae918c042421796fc8
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 8b58f64aeaf9..99551977ccb1 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -943,7 +943,7 @@ let
       freetype.dev
     ];
     simplexreg = [ pkgs.gsl ];
-    spate = [ pkgs.fftw.dev ];
+    spate = [ pkgs.pkg-config ];
     ssanv = [ pkgs.proj ];
     stsm = [ pkgs.gsl ];
     stringi = [ pkgs.pkg-config ];
@@ -1305,7 +1305,7 @@ let
       proj.dev
     ];
     showtext = [ pkgs.pkg-config ];
-    spate = [ pkgs.pkg-config ];
+    spate = [ pkgs.fftw ];
     stringi = [ pkgs.icu74 ];
     SynExtend = [ pkgs.zlib.dev ];
     sysfonts = with pkgs; [
