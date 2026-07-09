From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/42] rPackages.curl: fix dependencies
Date: Thu, 09 Jul 2026 14:49:36 +0000
Message-ID: <540016.patch.ef17ea63e0ef@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/ef17ea63e0efedb0e370ec7cbdf06d3dc03780b4
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 43f786061003..9d212e1436fa 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -494,7 +494,6 @@ let
     ];
     interpolation = [ pkgs.pkg-config ];
     clarabel = [ pkgs.cargo ];
-    curl = [ pkgs.curl.dev ];
     CytoML = [ pkgs.libxml2.dev ];
     data_table =
       with pkgs;
@@ -1134,6 +1133,7 @@ let
       zstd.dev
     ];
     blosc = [ pkgs.c-blosc ];
+    curl = [ pkgs.curl ];
     EHRmuse = [ pkgs.gsl.dev ];
     island = [ pkgs.gsl.dev ];
     knowYourCG = with pkgs; [
