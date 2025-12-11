From: "c6rg0" <gdrozbik08@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alglib -> 4.05.0 -> 4.06.0
Date: Thu, 11 Dec 2025 23:36:05 +0000
Message-ID: <470011.patch.c192f0a1e7d9@nixpkgs.nixlore.dev>
In-Reply-To: <470011@nixpkgs.nixlore.dev>
References: <470011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470011/commits/c192f0a1e7d975084a533d0ce8ae72f6221054c0
X-GitHub-Login: c6rg0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alglib/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alglib/package.nix b/pkgs/by-name/al/alglib/package.nix
index 620642ae1163..d6ce4bfb6fc7 100644
--- a/pkgs/by-name/al/alglib/package.nix
+++ b/pkgs/by-name/al/alglib/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "alglib3";
-  version = "4.05.0";
+  version = "4.06.0";
 
   src = fetchurl {
     url = "https://www.alglib.net/translator/re/alglib-${version}.cpp.gpl.tgz";
-    sha256 = "sha256-czgBhziKjAO17ZwXChsjOazIaNODRrGyswhc4j4/T9s=";
+    sha256 = "sha256-J/pLC4Fgy7Ks5PadGo7wmQz4lMh9/z9G3IbsisLTDGg=";
   };
 
   nativeBuildInputs = [
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   ];
 
   meta = {
-    description = "Numerical analysis and data processing library";
+    description = "Numerical analysis and data processing library for c++";
     homepage = "https://www.alglib.net/";
     license = lib.licenses.gpl2Plus;
     maintainers = [ lib.maintainers.paperdigits ];
