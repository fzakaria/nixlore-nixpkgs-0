From: "wolfram444" <kamiltox2006@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] e-imzo: 5.00 -> 6.3.7
Date: Fri, 10 Apr 2026 13:33:20 +0000
Message-ID: <508617.patch.57860cab30c8@nixpkgs.nixlore.dev>
In-Reply-To: <508617@nixpkgs.nixlore.dev>
References: <508617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508617/commits/57860cab30c85a35228fd01afbf4d63123d3dbe2
X-GitHub-Login: wolfram444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/e-/e-imzo/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/e-/e-imzo/package.nix b/pkgs/by-name/e-/e-imzo/package.nix
index 1c54c0a142bf..7a785e43dc0d 100644
--- a/pkgs/by-name/e-/e-imzo/package.nix
+++ b/pkgs/by-name/e-/e-imzo/package.nix
@@ -9,11 +9,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "e-imzo";
-  version = "5.00";
+  version = "6.3.7";
 
   src = fetchurl {
     url = "https://cdn.xinux.uz/e-imzo/E-IMZO-v${finalAttrs.version}.tar.gz";
-    hash = "sha256-jPAZu98prkC4NQlfA8/kJuw9qdCrSSSyzySSWPlIXpY=";
+    hash = "sha256-XjS9FAIqMc9tV1aeO8D6dP9hg7ppPE/iRHX/pmzfZmM=";
   };
 
   nativeBuildInputs = [
@@ -27,7 +27,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     install -m 755 -d $out/lib/e-imzo
     install -m 644 ./E-IMZO.jar $out/lib/e-imzo/
     install -m 644 ./E-IMZO.pem $out/lib/e-imzo/
-    install -m 644 ./truststore.jks $out/lib/e-imzo/
     cp -r ./lib $out/lib/e-imzo/
 
     makeWrapper ${jre8}/bin/java $out/bin/e-imzo \
