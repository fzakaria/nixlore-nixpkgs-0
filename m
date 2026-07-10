From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] rPackages.cpp11qpdf: fix dependencies
Date: Fri, 10 Jul 2026 20:14:09 +0000
Message-ID: <540492.patch.33c3ab1a1891@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/33c3ab1a1891979a39e9f0e865dc94d6db156203
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2d0446855a40..13bc4f476c42 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -579,10 +579,6 @@ let
     cld3 = [ pkgs.protobuf ];
     clustermq = [ pkgs.pkg-config ];
     cpp11bigwig = [ pkgs.curl ]; # for curl-config
-    cpp11qpdf = with pkgs; [
-      zlib.dev
-      libjpeg
-    ];
     crc32c = [
       pkgs.which
       pkgs.cmake
@@ -1249,6 +1245,10 @@ let
     clustermq = [ pkgs.zeromq ];
     coga = [ pkgs.gsl.dev ];
     cpp11bigwig = [ pkgs.zlib ];
+    cpp11qpdf = with pkgs; [
+      libjpeg
+      zlib
+    ];
     crandep = [ pkgs.gsl ];
     csaw = with pkgs; [
       zlib.dev
