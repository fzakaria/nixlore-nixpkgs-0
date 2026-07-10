From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] rPackages.jpeg: fix dependencies
Date: Fri, 10 Jul 2026 20:12:59 +0000
Message-ID: <540492.patch.54339d833906@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/54339d833906b00cd9efa5b60a1b94b4a125efb9
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 456905ad2a98..127d60d3f87d 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -778,7 +778,6 @@ let
     ];
     jSDM = [ pkgs.gsl ];
     jack = [ pkgs.pkg-config ];
-    jpeg = [ pkgs.libjpeg.dev ];
     jqr = [ pkgs.jq.dev ];
     kza = [ pkgs.pkg-config ];
     leidenAlg = [ pkgs.gmp.dev ];
@@ -1365,6 +1364,7 @@ let
       xz.dev
       bzip2.dev
     ];
+    jpeg = [ pkgs.libjpeg ];
     jqr = [ pkgs.jq.out ];
     knowYourCG = with pkgs; [
       zlib.dev
