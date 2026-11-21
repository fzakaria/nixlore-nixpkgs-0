From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shiru: 6.10.0 -> 6.10.1
Date: Sat, 21 Nov 2026 20:24:11 +0000
Message-ID: <591449.patch.4797fbd82744@nixpkgs.nixlore.dev>
In-Reply-To: <591449@nixpkgs.nixlore.dev>
References: <591449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591449/commits/4797fbd827442da4f5cbd20cbaa0449e217d14bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shiru/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shiru/package.nix b/pkgs/by-name/sh/shiru/package.nix
index 07b24b9bfc55..bca0add43b18 100644
--- a/pkgs/by-name/sh/shiru/package.nix
+++ b/pkgs/by-name/sh/shiru/package.nix
@@ -19,13 +19,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "shiru";
-  version = "6.10.0";
+  version = "6.10.1";
 
   src = fetchFromGitHub {
     owner = "RockinChaos";
     repo = "shiru";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EInwshV1JSDnNxY4VsiDMPHLLBQ+xFHh5aQuzAg8D5g=";
+    hash = "sha256-+aVI4wTpecz19eYEMO1UJWwQ0bCk5csica0o0IRmfZM=";
   };
 
   patches = [
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
       cd electron
     '';
     fetcherVersion = 5;
-    hash = "sha256-hez5RgvuqlSJ9Nmeu56v6Tcz3Am5vVwhsDqWXCgbwJE=";
+    hash = "sha256-9VTlGYGyaSHnaVrRrty/SAZiHfZ63SmZH4pUnUoL2xA=";
   };
 
   buildPhase = ''
