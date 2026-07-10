From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] rPackages.CellBarcode: fix dependencies
Date: Fri, 10 Jul 2026 20:13:04 +0000
Message-ID: <540492.patch.78e958a46b0b@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/78e958a46b0b7c6a17ce196caeb9e9a560725517
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 1151363290db..3d1ce3cf2348 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -421,7 +421,6 @@ let
     BiocCheck = [ pkgs.which ];
     Cairo = [ pkgs.pkg-config ];
     Cardinal = [ pkgs.which ];
-    CellBarcode = [ pkgs.zlib ];
     ChemmineOB = [ pkgs.pkg-config ];
     CytoML = [ pkgs.libxml2.dev ];
     DEploid = [ pkgs.zlib.dev ];
@@ -1068,6 +1067,7 @@ let
     CLVTools = [ pkgs.gsl ];
     CNEr = with pkgs; [ zlib ];
     Cairo = [ pkgs.cairo ];
+    CellBarcode = [ pkgs.zlib ];
     ChemmineOB = with pkgs; [
       eigen
       openbabel
