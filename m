From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frankenphp: 1.14.0 -> 1.14.1
Date: Fri, 11 Dec 2026 09:44:59 +0000
Message-ID: <600712.patch.a18191d4ce71@nixpkgs.nixlore.dev>
In-Reply-To: <600712@nixpkgs.nixlore.dev>
References: <600712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600712/commits/a18191d4ce71b426dfb09ef5188b31c03b6033e4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 362a16e836b8381d30f56f2e972760406bd81f98)
---
 pkgs/by-name/fr/frankenphp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/frankenphp/package.nix b/pkgs/by-name/fr/frankenphp/package.nix
index 089470831c1d..27721c9da497 100644
--- a/pkgs/by-name/fr/frankenphp/package.nix
+++ b/pkgs/by-name/fr/frankenphp/package.nix
@@ -30,13 +30,13 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "frankenphp";
-  version = "1.14.0";
+  version = "1.14.1";
 
   src = fetchFromGitHub {
     owner = "php";
     repo = "frankenphp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-drHX7P3xmnYSVWf29oV5fm5iJwsvlSqrAh/Wth65mP4=";
+    hash = "sha256-PQo39S+oc35raF3P+jZwVWPKTsKFUKB7vnFMntMCkVc=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/caddy";
@@ -44,7 +44,7 @@ buildGo127Module (finalAttrs: {
   # frankenphp requires C code that would be removed with `go mod tidy`
   # https://github.com/golang/go/issues/26366
   proxyVendor = true;
-  vendorHash = "sha256-Kzntw2a7YnkKFP9xe/mSG6v5LwisiAWKwSurSvPdbkw=";
+  vendorHash = "sha256-cXuJ+SBK8AidJ0yeHt/cVmrYPckM2x0xo/iesAx+vvY=";
 
   buildInputs = [
     phpUnwrapped
