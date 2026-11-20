From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frankenphp: 1.13.5 -> 1.13.6
Date: Fri, 20 Nov 2026 11:21:37 +0000
Message-ID: <590819.patch.68c57031392c@nixpkgs.nixlore.dev>
In-Reply-To: <590819@nixpkgs.nixlore.dev>
References: <590819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590819/commits/68c57031392cbebc4f79af372dbd78eb670a68de
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c3056990ab7fc85522cb82115467911ec3d09b3f)
---
 pkgs/by-name/fr/frankenphp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/frankenphp/package.nix b/pkgs/by-name/fr/frankenphp/package.nix
index 0d7a8565c3da..3e90b5348dd2 100644
--- a/pkgs/by-name/fr/frankenphp/package.nix
+++ b/pkgs/by-name/fr/frankenphp/package.nix
@@ -30,13 +30,13 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "frankenphp";
-  version = "1.13.5";
+  version = "1.13.6";
 
   src = fetchFromGitHub {
     owner = "php";
     repo = "frankenphp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QVDomvFyWS7/IvjRCP6OshuY4j78Awv8Anx7/LJS8Ok=";
+    hash = "sha256-8V/yfi4z8rqe+8MARDLkwGVZ+mT6DcH2KaDRJeuWzpM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/caddy";
@@ -44,7 +44,7 @@ buildGo127Module (finalAttrs: {
   # frankenphp requires C code that would be removed with `go mod tidy`
   # https://github.com/golang/go/issues/26366
   proxyVendor = true;
-  vendorHash = "sha256-zqnBEKHw0VPvIoP1eX6uKlhDaVCyjicxQlr7uXcEyeQ=";
+  vendorHash = "sha256-Kzntw2a7YnkKFP9xe/mSG6v5LwisiAWKwSurSvPdbkw=";
 
   buildInputs = [
     phpUnwrapped
