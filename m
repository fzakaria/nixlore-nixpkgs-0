From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/42] rPackages.image_textlinedetector: fix dependencies
Date: Thu, 09 Jul 2026 14:50:13 +0000
Message-ID: <540016.patch.af7e271f5774@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/af7e271f5774543d8f5b4a1a2ddae30ee28eb3b6
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 5fba129a5f19..0860406d7ec0 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -486,6 +486,7 @@ let
       rustc
     ];
     interpolation = [ pkgs.pkg-config ];
+    image_textlinedetector = [ pkgs.pkg-config ];
     clarabel = [ pkgs.cargo ];
     CytoML = [ pkgs.libxml2.dev ];
     data_table =
@@ -1254,10 +1255,7 @@ let
       gmp
       mpfr
     ];
-    image_textlinedetector = with pkgs; [
-      pkg-config
-      opencv
-    ];
+    image_textlinedetector = [ pkgs.opencv ];
     lwgeom = [ pkgs.proj ];
     magick = [ pkgs.imagemagick ];
     mwaved = [ pkgs.pkg-config ];
