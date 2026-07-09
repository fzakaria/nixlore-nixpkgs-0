From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/42] rPackages.ravetools: fix dependencies
Date: Thu, 09 Jul 2026 14:49:56 +0000
Message-ID: <540016.patch.627a18480960@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/627a184809605ba2676d4b323aeced982c60fbbc
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index ddd18777563a..c7d275761a17 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -658,6 +658,7 @@ let
     rsbml = [ pkgs.pkg-config ];
     rvg = [ pkgs.libpng.dev ];
     SuperGauss = [ pkgs.pkg-config ];
+    ravetools = [ pkgs.pkg-config ];
     MAGEE = [
       pkgs.zlib.dev
       pkgs.bzip2.dev
@@ -1233,10 +1234,7 @@ let
     RNifti = [ pkgs.zlib ];
     RNiftyReg = [ pkgs.zlib ];
     SuperGauss = [ pkgs.fftw ];
-    ravetools = with pkgs; [
-      pkg-config
-      fftw.dev
-    ];
+    ravetools = [ pkgs.fftw ];
     specklestar = [ pkgs.fftw.dev ];
     cartogramR = with pkgs; [
       fftw.dev
