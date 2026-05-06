From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goaway: 0.63.7 -> 0.63.15
Date: Wed, 06 May 2026 19:42:40 +0000
Message-ID: <517420.patch.e59d4a1f1af3@nixpkgs.nixlore.dev>
In-Reply-To: <517420@nixpkgs.nixlore.dev>
References: <517420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517420/commits/e59d4a1f1af3c2a5a018ad2f11a0fac3b11a729c
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goaway/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/goaway/package.nix b/pkgs/by-name/go/goaway/package.nix
index 0c2cdd335551..3f9131cfaf61 100644
--- a/pkgs/by-name/go/goaway/package.nix
+++ b/pkgs/by-name/go/goaway/package.nix
@@ -12,13 +12,13 @@
 }:
 
 let
-  version = "0.63.7";
+  version = "0.63.15";
 
   src = fetchFromGitHub {
     owner = "pommee";
     repo = "goaway";
     tag = "v${version}";
-    hash = "sha256-XNjp9fSMu5AdLnFNsh7Lrf1J06sPZPjvlNFkDa1QDJQ=";
+    hash = "sha256-jtUAMCGdFmt89kchHdy9AnSMKu1rZeTLPcFIzqipOyw=";
   };
 
   goaway-web = stdenvNoCC.mkDerivation (finalAttrs: {
@@ -29,7 +29,7 @@ let
       inherit (finalAttrs) pname version src;
       sourceRoot = "${finalAttrs.src.name}/client";
       fetcherVersion = 3;
-      hash = "sha256-1YZf32lDwX3e9EC0Uixyo+yDczfU4/ZSlG+jFZwf+38=";
+      hash = "sha256-GM86Os1OQaagD61BEIIsqhWJNVPFA9Z5RiYWyHlQlwY=";
     };
 
     pnpmRoot = "client";
@@ -66,7 +66,7 @@ buildGo126Module (finalAttrs: {
     goaway-web
     ;
 
-  vendorHash = "sha256-QgacBw+kpGdv8fAPQyndrHTxY1JrxFRf2qCS7etjNfw=";
+  vendorHash = "sha256-tSTvySLBo9cM9+Ul45TrGDruTllE/HWLdYmzqMDIYEQ=";
 
   ldflags = [
     "-s"
