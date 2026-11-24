From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stalwart_1: 1.1.1 -> 1.2.0
Date: Tue, 24 Nov 2026 01:43:10 +0000
Message-ID: <592374.patch.9d66def4376d@nixpkgs.nixlore.dev>
In-Reply-To: <592374@nixpkgs.nixlore.dev>
References: <592374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592374/commits/9d66def4376de836d9fcfac0cabc4288f1db72f2
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* changelog: https://github.com/stalwartlabs/stalwart/releases/tag/v1.2.0
* diff: https://github.com/stalwartlabs/stalwart/compare/v1.1.1...v1.2.0

Resolves: #592190
---
 pkgs/by-name/st/stalwart_1/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_1/package.nix b/pkgs/by-name/st/stalwart_1/package.nix
index aa89ad040796..f3199caa9181 100644
--- a/pkgs/by-name/st/stalwart_1/package.nix
+++ b/pkgs/by-name/st/stalwart_1/package.nix
@@ -24,7 +24,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart" + (lib.optionalString stalwartEnterprise "-enterprise");
-  version = "1.1.1";
+  version = "1.2.0";
 
   __structuredAttrs = true;
 
@@ -32,10 +32,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "stalwartlabs";
     repo = "stalwart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qspkVWx2myrPzctMRrPse3m1tniRe5L7+cAOr8avML8=";
+    hash = "sha256-YZbnObGT94N31yQwEwERDeC0QoOOBs6oSxfbptRw1Zc=";
   };
 
-  cargoHash = "sha256-Wdqv6GAsQZNlt6xdiM/iEyP8WBYK26z0d3fA7iedVoU=";
+  cargoHash = "sha256-2pMTJYkvmc3hryTv0N5aMD2VHiE52ZcCctJqZOC8uU8=";
 
   env = {
     ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
