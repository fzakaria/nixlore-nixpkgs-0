From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curlMinimal: 8.22.0 -> 8.23.0
Date: Wed, 14 Oct 2026 16:37:48 +0000
Message-ID: <574057.patch.383bb0dd6fc0@nixpkgs.nixlore.dev>
In-Reply-To: <574057@nixpkgs.nixlore.dev>
References: <574057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574057/commits/383bb0dd6fc09ae3315915a6d0208b0e8392df09
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://daniel.haxx.se/blog/2026/10/14/curl-8-23-0/
https://curl.se/ch/8.23.0.html

Fixes a bunch of low severity and one high severity vulnerabilities:
https://curl.se/docs/vuln-8.22.0.html

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/cu/curlMinimal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index a81f5ecd2b4a..442d5a7c36af 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -88,7 +88,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "curl";
-  version = "8.22.0";
+  version = "8.23.0";
 
   src = fetchurl {
     urls = [
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
         builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
       }/curl-${finalAttrs.version}.tar.xz"
     ];
-    hash = "sha256-9+866KIuUh8omAP+k1Q+tkwym1iqc6niJN/ZFaKl9Pc=";
+    hash = "sha256-ja3X0lNqMU+YKtBaZRtxP0Jr99Aswsds/7l5byIY5sU=";
   };
 
   # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion
