From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] rPackages.fingerPro: fix dependencies
Date: Fri, 10 Jul 2026 20:14:17 +0000
Message-ID: <540492.patch.a977cd634e94@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/a977cd634e94f4f0cf5b317e79805dddb4b6787f
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 30f6abddee4b..a2e9e4e547cf 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -614,7 +614,7 @@ let
     ];
     fftw = [ pkgs.pkg-config ];
     fftwtools = [ pkgs.pkg-config ];
-    fingerPro = [ pkgs.gsl ];
+    fingerPro = [ pkgs.gsl ]; # for gsl-config via RcppGSL
     fio = with pkgs; [
       cargo
       rustc
@@ -1275,6 +1275,7 @@ let
     fastpng = [ pkgs.zlib ];
     fftw = [ pkgs.fftw ];
     fftwtools = [ pkgs.fftw ];
+    fingerPro = [ pkgs.gsl ];
     flan = [ pkgs.gsl ];
     flowWorkspace = [ pkgs.zlib.dev ];
     fs = [ pkgs.libuv ];
