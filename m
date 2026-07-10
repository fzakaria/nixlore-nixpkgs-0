From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] rPackages.bnpmr: fix dependencies
Date: Fri, 10 Jul 2026 20:14:05 +0000
Message-ID: <540492.patch.9431fbf59217@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/9431fbf59217c79ded79837e87a59a59f76e67c0
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 6b5ddb784799..64f8017812f5 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -559,7 +559,6 @@ let
     ];
     bioacoustics = [ pkgs.cmake ];
     blosc = [ pkgs.pkg-config ];
-    bnpmr = [ pkgs.gsl ];
     cairoDevice = [ pkgs.pkg-config ];
     cartogramR = [ pkgs.pkg-config ];
     caugi = with pkgs; [
@@ -1239,6 +1238,7 @@ let
     bio3d = [ pkgs.zlib ];
     bioacoustics = [ pkgs.fftw ];
     blosc = [ pkgs.c-blosc ];
+    bnpmr = [ pkgs.gsl ];
     cairoDevice = [ pkgs.gtk2 ];
     cartogramR = [ pkgs.fftw ];
     catSurv = [ pkgs.gsl ];
