From: =?utf-8?q?Ren=C3=A9_Neumann?= <necoro@necoro.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adminneo: 5.5.0 -> 5.5.1
Date: Sun, 09 Aug 2026 12:33:45 +0000
Message-ID: <550770.patch.0bf60bde36c2@nixpkgs.nixlore.dev>
In-Reply-To: <550770@nixpkgs.nixlore.dev>
References: <550770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550770/commits/0bf60bde36c22463259f821e4702f56135d35e56
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adminneo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adminneo/package.nix b/pkgs/by-name/ad/adminneo/package.nix
index c9e7b0dc15cd..b7ee74063796 100644
--- a/pkgs/by-name/ad/adminneo/package.nix
+++ b/pkgs/by-name/ad/adminneo/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "adminneo";
-  version = "5.5.0";
+  version = "5.5.1";
 
   src = fetchFromGitHub {
     owner = "adminneo-org";
     repo = "adminneo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8A+sCojrtwsQdsJck1Cy1UBl8gFhuvsWq2ISbVkhh0Q=";
+    hash = "sha256-hGRuEtOgk2EBCTBv2jMGsV3KjiHRapxDvjnFDTSnPqg=";
   };
 
   nativeBuildInputs = [
@@ -29,7 +29,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir $out
-    cp compiled/adminneo-${finalAttrs.version}.php $out/adminneo.php
+    cp compiled/adminneo.php $out/adminneo.php
     # for compatibility
     ln -s adminneo.php $out/index.php
   ''
