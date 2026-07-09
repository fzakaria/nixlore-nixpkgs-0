From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/42] rPackages.qpdf: fix dependencies
Date: Thu, 09 Jul 2026 14:49:37 +0000
Message-ID: <540016.patch.4be860560b3b@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/4be860560b3bdbf06967d2158b1a41aa7e79dfd6
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 9d212e1436fa..096e9dc21bae 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -707,7 +707,7 @@ let
       pkgs.pkg-config
       pkgs.clp
     ];
-    pdftools = [ pkgs.poppler.dev ];
+    pdftools = [ pkgs.pkg-config ];
     PEPBVS = [ pkgs.gsl ];
     phytools = [ pkgs.which ];
     PKI = [ pkgs.openssl.dev ];
@@ -1294,7 +1294,7 @@ let
       protobuf
       zlib.dev
     ];
-    pdftools = [ pkgs.pkg-config ];
+    pdftools = [ pkgs.poppler ];
     qckitfastq = [ pkgs.zlib.dev ];
     raer = with pkgs; [
       zlib.dev
