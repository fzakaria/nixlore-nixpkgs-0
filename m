From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/42] rPackages.cairoDevice: mostly fix dependencies
Date: Thu, 09 Jul 2026 14:50:11 +0000
Message-ID: <540016.patch.ae908002a676@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/ae908002a6760f43fb3f26910d969ae2a9c75eb2
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index ec41c0848036..d232f96b1dc4 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -476,7 +476,7 @@ let
       cargo
       rustc
     ];
-    cairoDevice = [ pkgs.gtk2.dev ];
+    cairoDevice = [ pkgs.pkg-config ];
     Cairo = [ pkgs.pkg-config ];
     Cardinal = [ pkgs.which ];
     chebpol = [ pkgs.fftw.dev ];
@@ -1192,7 +1192,7 @@ let
       libxslt
     ];
     apsimx = [ pkgs.which ];
-    cairoDevice = [ pkgs.pkg-config ];
+    cairoDevice = [ pkgs.gtk2 ];
     CBN2Path = [ pkgs.gsl ];
     chebpol = [ pkgs.pkg-config ];
     baseline = [ pkgs.lapack ];
