From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inform7: update to live src
Date: Sun, 21 Dec 2025 16:39:49 +0000
Message-ID: <473010.patch.0a33f838c3b2@nixpkgs.nixlore.dev>
In-Reply-To: <473010@nixpkgs.nixlore.dev>
References: <473010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473010/commits/0a33f838c3b2b685781b802973f74daa9232578f
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inform7/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/in/inform7/package.nix b/pkgs/by-name/in/inform7/package.nix
index e31b831faec1..2436c039288d 100644
--- a/pkgs/by-name/in/inform7/package.nix
+++ b/pkgs/by-name/in/inform7/package.nix
@@ -7,12 +7,9 @@
   gnutar,
   gzip,
 }:
-let
-  version = "6M62";
-in
 stdenv.mkDerivation {
   pname = "inform7";
-  inherit version;
+  version = "6M62";
   buildInputs = [
     perl
     coreutils
@@ -20,8 +17,8 @@ stdenv.mkDerivation {
     gzip
   ];
   src = fetchzip {
-    url = "http://inform7.com/download/content/6M62/I7_6M62_Linux_all.tar.gz";
-    sha256 = "0bk0pfymvsn1g8ci0pfdw7dgrlzb232a8pc67y2xk6zgpf3m41vj";
+    url = "http://emshort.com/inform-app-archive/6M62/I7_6M62_Linux_all.tar.gz";
+    hash = "sha256-f/ICxCl2VPBMZwXsk7ahD3kV8XF+CEi21x9mm8ElP/Y=";
   };
   preConfigure = "touch Makefile.PL";
   buildPhase = "";
@@ -38,7 +35,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Design system for interactive fiction";
     mainProgram = "i7";
-    homepage = "http://inform7.com/";
+    homepage = "http://emshort.com/inform-app-archive";
     license = lib.licenses.artistic2;
     maintainers = with lib.maintainers; [ mbbx6spp ];
     platforms = lib.platforms.unix;
