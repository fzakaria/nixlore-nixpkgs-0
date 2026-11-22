From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tranquil-pds-frontend: 0.8.0 -> 0.9.1
Date: Sun, 22 Nov 2026 21:27:12 +0000
Message-ID: <591861.patch.eab2dbb76ba8@nixpkgs.nixlore.dev>
In-Reply-To: <591861@nixpkgs.nixlore.dev>
References: <591861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591861/commits/eab2dbb76ba8487e7d72ebf64a45142263111cba
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://tangled.org/tranquil.farm/tranquil-pds/blob/main/CHANGELOG.md#090
https://tangled.org/tranquil.farm/tranquil-pds/blob/main/CHANGELOG.md#091
---
 pkgs/by-name/tr/tranquil-pds-frontend/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tranquil-pds-frontend/package.nix b/pkgs/by-name/tr/tranquil-pds-frontend/package.nix
index 4bea828e5005..cb8160ae6044 100644
--- a/pkgs/by-name/tr/tranquil-pds-frontend/package.nix
+++ b/pkgs/by-name/tr/tranquil-pds-frontend/package.nix
@@ -12,12 +12,12 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tranquil-frontend";
-  version = "0.8.0";
+  version = "0.9.1";
 
   src = fetchFromTangled {
     did = "did:plc:jj6ajj6duxnlthwtnob4qyuv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0/eBbeO31lCI99TNSSQlk9QaWzegpAuYyGCQMupPb9s=";
+    hash = "sha256-G+8jFPbBzXLE40sC8oxfSUVU1T8aFlb6GJJ+nGvs1iY=";
   };
   sourceRoot = "${finalAttrs.src.name}/frontend";
 
@@ -29,8 +29,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       sourceRoot
       ;
     inherit pnpm;
-    fetcherVersion = 4;
-    hash = "sha256-+P4UUkZKQJVfGbDFKR0gRMU+wYK9K7NBYo1s/ebRK9I=";
+    fetcherVersion = 5;
+    hash = "sha256-XW18EsInZHOpg9rYC/W7PDl5D0458VnKUswone6rWwI=";
   };
 
   strictDeps = true;
