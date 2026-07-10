From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] rPackages.GLAD: fix dependencies
Date: Fri, 10 Jul 2026 20:13:12 +0000
Message-ID: <540492.patch.b01cc972c7b3@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/b01cc972c7b3df9c36953c8c13232129511b99a2
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 721c0e41de86..c00d12bc5ed3 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -423,7 +423,7 @@ let
     Cardinal = [ pkgs.which ];
     ChemmineOB = [ pkgs.pkg-config ];
     CytoML = [ pkgs.libxml2 ]; # for xml2-config
-    GLAD = [ pkgs.gsl ];
+    GLAD = [ pkgs.gsl ]; # for gsl-config
     GPBayes = [ pkgs.gsl ];
     GeneralizedWendland = [ pkgs.gsl ];
     HiCParser = [ pkgs.zlib ];
@@ -1081,6 +1081,7 @@ let
       bzip2.dev
       xz.dev
     ];
+    GLAD = [ pkgs.gsl ];
     GMMAT = with pkgs; [
       zlib.dev
       bzip2.dev
