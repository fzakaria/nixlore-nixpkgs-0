From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pcsc-cyberjack: 3.99.5_SP15 -> 3.99.5_SP17
Date: Thu, 24 Sep 2026 10:56:14 +0000
Message-ID: <566478.patch.8f8f709d3f98@nixpkgs.nixlore.dev>
In-Reply-To: <566478@nixpkgs.nixlore.dev>
References: <566478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566478/commits/8f8f709d3f9869365b6a2e58dbc1fa4c17806229
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcsc-cyberjack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pc/pcsc-cyberjack/package.nix b/pkgs/by-name/pc/pcsc-cyberjack/package.nix
index 8fe7d8722d0a..0a10bc03b4a2 100644
--- a/pkgs/by-name/pc/pcsc-cyberjack/package.nix
+++ b/pkgs/by-name/pc/pcsc-cyberjack/package.nix
@@ -10,7 +10,7 @@
 
 let
   version = "3.99.5";
-  suffix = "SP15";
+  suffix = "SP17";
   tarBall = "${version}final.${suffix}";
 
 in
@@ -19,8 +19,8 @@ stdenv.mkDerivation rec {
   inherit version;
 
   src = fetchurl {
-    url = "https://support.reiner-sct.de/downloads/LINUX/V${version}_${suffix}/pcsc-cyberjack_${tarBall}.tar.bz2";
-    sha256 = "sha256-rLfCgyRQcYdWcTdnxLPvUAgy1lLtUbNRELkQsR69Rno=";
+    url = "https://support.reiner-sct.de/downloads/LINUX/V${version}_${suffix}/pcsc-cyberjack-${tarBall}.tar.bz2";
+    sha256 = "sha256-8ajhXbOkJosNecMqdhlbNNeVGLuJFoVEPiUzEfnp0wo=";
   };
 
   outputs = [
