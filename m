From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lk-jwt-service: 0.9.0 -> 0.10.0
Date: Wed, 09 Dec 2026 16:22:10 +0000
Message-ID: <599904.patch.417eade87881@nixpkgs.nixlore.dev>
In-Reply-To: <599904@nixpkgs.nixlore.dev>
References: <599904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599904/commits/417eade87881739bb225efe9dd0b4091768ee993
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b0eb2d29c240dc375d4ff36ad4562a0bcea66f20)
---
 pkgs/by-name/lk/lk-jwt-service/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lk/lk-jwt-service/package.nix b/pkgs/by-name/lk/lk-jwt-service/package.nix
index eac485c0b248..4ed3ba21d439 100644
--- a/pkgs/by-name/lk/lk-jwt-service/package.nix
+++ b/pkgs/by-name/lk/lk-jwt-service/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lk-jwt-service";
-  version = "0.9.0";
+  version = "0.10.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "element-hq";
     repo = "lk-jwt-service";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4e8mPfpP1JRSvzYSEQQZ15y9vxzviVTskR/MDMczoPA=";
+    hash = "sha256-wZCIWkq1dwoj0Se86jHw0EIGAFUkiOZ+Dc94oTr+6a0=";
   };
 
-  cargoHash = "sha256-fWaeKuE9nr+yKT8ZInR79LDwwg1VsA2jdN/wdhtgln8=";
+  cargoHash = "sha256-lUsjLpTYZvPJc3UIxKwiMOiJZb2+w8Ju00gn7wxcVGY=";
 
   buildInputs = [
     aws-lc
