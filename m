From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/42] rPackages.fftw: fix dependencies
Date: Thu, 09 Jul 2026 14:49:46 +0000
Message-ID: <540016.patch.203ebb561a7b@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/203ebb561a7bd5630d74a1526a5cd2e67b590d13
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index a31919164c6e..ccc610ba7297 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -528,7 +528,7 @@ let
       cargo
       rustc
     ];
-    fftw = [ pkgs.fftw.dev ];
+    fftw = [ pkgs.pkg-config ];
     fftwtools = with pkgs; [
       fftw.dev
       pkg-config
@@ -1227,7 +1227,7 @@ let
     ];
     fs = [ pkgs.libuv ];
     pgenlibr = [ pkgs.zlib.dev ];
-    fftw = [ pkgs.pkg-config ];
+    fftw = [ pkgs.fftw ];
     gdtools = [ pkgs.pkg-config ];
     archive = [ pkgs.libarchive ];
     lpsymphony = with pkgs; [
