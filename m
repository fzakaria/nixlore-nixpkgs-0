From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usql: 0.20.8 -> 0.21.1
Date: Thu, 12 Mar 2026 19:12:26 +0000
Message-ID: <499348.patch.e568c86eddf9@nixpkgs.nixlore.dev>
In-Reply-To: <499348@nixpkgs.nixlore.dev>
References: <499348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499348/commits/e568c86eddf9896a0243186f85d0a0e6ca957b97
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xo/usql/compare/v0.20.8...v0.21.1
---
 pkgs/by-name/us/usql/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/us/usql/package.nix b/pkgs/by-name/us/usql/package.nix
index a810a9d84125..1edab1462858 100644
--- a/pkgs/by-name/us/usql/package.nix
+++ b/pkgs/by-name/us/usql/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  buildGoModule,
+  buildGo126Module,
   unixodbc,
   icu,
   nix-update-script,
@@ -9,15 +9,15 @@
   usql,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo126Module (finalAttrs: {
   pname = "usql";
-  version = "0.20.8";
+  version = "0.21.1";
 
   src = fetchFromGitHub {
     owner = "xo";
     repo = "usql";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oaimplnmNpr3nMGNmiXmE9L03SfifjfncI9ZPiJg6JI=";
+    hash = "sha256-WaIHm7ozH/R8ByWNTtk8tbv5qOxPB4huexew9VRcLEc=";
   };
 
   buildInputs = [
@@ -25,7 +25,7 @@ buildGoModule (finalAttrs: {
     icu
   ];
 
-  vendorHash = "sha256-bu9vU7rpq8sg5zHcmbOhdOkO18ci4dUErsLwip0j3Jo=";
+  vendorHash = "sha256-JhVqXBC9eRfe5fehw+9zhj93wxCelCTbbsH4/hOPhgw=";
   proxyVendor = true;
 
   # Exclude drivers from the bad group
