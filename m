From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/42] rPackages.odbc: fix dependencies
Date: Thu, 09 Jul 2026 14:50:02 +0000
Message-ID: <540016.patch.24e588a2bb2f@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/24e588a2bb2fe03545dc3a7f63c272dcfb54c2a7
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index dda7b14d64df..6eab5ac8fdd5 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -680,7 +680,7 @@ let
     neojags = [ pkgs.jags ];
     nloptr = [ pkgs.pkg-config ];
     n1qn1 = [ pkgs.gfortran ];
-    odbc = [ pkgs.unixodbc ];
+    odbc = [ pkgs.pkg-config ];
     opencv = [ pkgs.pkg-config ];
     pak = [ pkgs.curl.dev ];
     pander = with pkgs; [
@@ -1261,7 +1261,7 @@ let
     magick = [ pkgs.imagemagick ];
     mwaved = [ pkgs.pkg-config ];
     nloptr = [ pkgs.nlopt ];
-    odbc = [ pkgs.pkg-config ];
+    odbc = [ pkgs.unixodbc ];
     openssl = [ pkgs.pkg-config ];
     otelsdk = with pkgs; [
       protobuf
