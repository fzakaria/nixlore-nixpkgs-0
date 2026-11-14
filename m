From: "Romain R." <26930402+rrarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picolisp: 24.3.30 -> 26.9.25
Date: Sat, 14 Nov 2026 22:12:46 +0000
Message-ID: <588375.patch.cb12559ac482@nixpkgs.nixlore.dev>
In-Reply-To: <588375@nixpkgs.nixlore.dev>
References: <588375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588375/commits/cb12559ac482cd057b19aae75f115a58a5625759
X-GitHub-Login: rrarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picolisp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/picolisp/package.nix b/pkgs/by-name/pi/picolisp/package.nix
index 188dfeea5eb7..898187b21abe 100644
--- a/pkgs/by-name/pi/picolisp/package.nix
+++ b/pkgs/by-name/pi/picolisp/package.nix
@@ -13,10 +13,10 @@
 
 stdenv.mkDerivation {
   pname = "PicoLisp";
-  version = "24.3.30";
+  version = "26.9.25";
   src = fetchurl {
-    url = "https://www.software-lab.de/picoLisp-24.3.tgz";
-    sha256 = "sha256-FB43DAjHBFgxdysoLzBXLxii52a2CCh1skZP/RTzfdc=";
+    url = "https://software-lab.de/picoLisp-26.9.tgz";
+    sha256 = "sha256-uvfX1xWkBkYPWodTp6fkHPqHnRANqL72pAVPAmS4fro";
   };
 
   nativeBuildInputs = [
