From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pay-respects: 0.8.8 -> 0.9.0
Date: Wed, 04 Nov 2026 12:40:22 +0000
Message-ID: <583178.patch.916d25e1cf3d@nixpkgs.nixlore.dev>
In-Reply-To: <583178@nixpkgs.nixlore.dev>
References: <583178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583178/commits/916d25e1cf3df9a40c1ac323264a728b54f327ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pay-respects/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/pay-respects/package.nix b/pkgs/by-name/pa/pay-respects/package.nix
index fcc39f3f565f..d2c33eafe584 100644
--- a/pkgs/by-name/pa/pay-respects/package.nix
+++ b/pkgs/by-name/pa/pay-respects/package.nix
@@ -9,7 +9,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pay-respects";
-  version = "0.8.8";
+  version = "0.9.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "iff";
     repo = "pay-respects";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z7GQst70KGNTWAd3sb5eoDnMR2RAmw9RNw3qPeoLWSQ=";
+    hash = "sha256-bFPYpAl1wf+0wFLdcl5aQOTyLxgUV8y6LJdfO/37wns=";
   };
 
-  cargoHash = "sha256-d3RCjCxJXb5YLai1ZqWKifbb2nLG5j1psuvAorNgFGg=";
+  cargoHash = "sha256-HiZci2m+0qzFbp4HN+WwxohJfSHWo2xSw5N35y7aWso=";
 
   env = {
     _DEF_PR_AI_API_KEY = "";
