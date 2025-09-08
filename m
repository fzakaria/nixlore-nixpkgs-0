From: "Fabian Bull" <spam+github@fbull.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jdt-language-server: 1.49.0 -> 1.50.0
Date: Mon, 08 Sep 2025 17:42:38 +0000
Message-ID: <441264.patch.e1fa44bb63a2@nixpkgs.nixlore.dev>
In-Reply-To: <441264@nixpkgs.nixlore.dev>
References: <441264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441264/commits/e1fa44bb63a2808cff4d252ea7feb0eb85305fc5
X-GitHub-Login: peri4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jd/jdt-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jd/jdt-language-server/package.nix b/pkgs/by-name/jd/jdt-language-server/package.nix
index b2ee06595b5c..685ce0107274 100644
--- a/pkgs/by-name/jd/jdt-language-server/package.nix
+++ b/pkgs/by-name/jd/jdt-language-server/package.nix
@@ -7,15 +7,15 @@
 }:
 
 let
-  timestamp = "202507311558";
+  timestamp = "202509041425";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "jdt-language-server";
-  version = "1.49.0";
+  version = "1.50.0";
 
   src = fetchurl {
     url = "https://download.eclipse.org/jdtls/milestones/${finalAttrs.version}/jdt-language-server-${finalAttrs.version}-${timestamp}.tar.gz";
-    hash = "sha256-o/n7WSH1Jz0Pj+Q2WzY/utG9wuhpkdsxSbLXbxJlvNc=";
+    hash = "sha256-MpLFwziI+Vqw/3GOd37pT/VJa4Y1ojqIRLh27gkOveo=";
   };
 
   sourceRoot = ".";
