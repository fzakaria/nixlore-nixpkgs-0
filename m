From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ffado: 2.4.9 -> 2.5.0
Date: Thu, 03 Sep 2026 12:35:05 +0000
Message-ID: <559517.patch.ee8cfe4f5752@nixpkgs.nixlore.dev>
In-Reply-To: <559517@nixpkgs.nixlore.dev>
References: <559517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559517/commits/ee8cfe4f57526846c278325dda0bb676ee2d2b55
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffado/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ff/ffado/package.nix b/pkgs/by-name/ff/ffado/package.nix
index 64842a377e6e..ad0e41e2c3c7 100644
--- a/pkgs/by-name/ff/ffado/package.nix
+++ b/pkgs/by-name/ff/ffado/package.nix
@@ -37,7 +37,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "ffado";
-  version = "2.4.9";
+  version = "2.5.0";
 
   outputs = [
     "out"
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://www.ffado.org/files/libffado-${version}.tgz";
-    hash = "sha256-xELFL60Ryv1VE7tOhGyFHxAchIT4karFRe0ZDo/U0Q8=";
+    hash = "sha256-JcEtk9U5iPPK+ZZSNu03nxZ6vePqTMYzsTTuYlTYfKE=";
   };
 
   prePatch = ''
