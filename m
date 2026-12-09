From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lk-jwt-service: 0.10.0 -> 0.10.1
Date: Wed, 09 Dec 2026 16:12:22 +0000
Message-ID: <599899.patch.b8fab6f138b6@nixpkgs.nixlore.dev>
In-Reply-To: <599899@nixpkgs.nixlore.dev>
References: <599899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599899/commits/b8fab6f138b65886d4bebeaeec1e8f010641e30f
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/element-hq/lk-jwt-service/compare/v0.10.0...v0.10.1

Changelog: https://github.com/element-hq/lk-jwt-service/releases/tag/v0.10.1
---
 pkgs/by-name/lk/lk-jwt-service/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lk/lk-jwt-service/package.nix b/pkgs/by-name/lk/lk-jwt-service/package.nix
index 17088294e4cc..a84045842c8b 100644
--- a/pkgs/by-name/lk/lk-jwt-service/package.nix
+++ b/pkgs/by-name/lk/lk-jwt-service/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lk-jwt-service";
-  version = "0.10.0";
+  version = "0.10.1";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "element-hq";
     repo = "lk-jwt-service";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wZCIWkq1dwoj0Se86jHw0EIGAFUkiOZ+Dc94oTr+6a0=";
+    hash = "sha256-Ne5NyRX5Vl66mxem9gaaAEYL+zZdbr6MGvB/8solfJk=";
   };
 
-  cargoHash = "sha256-lUsjLpTYZvPJc3UIxKwiMOiJZb2+w8Ju00gn7wxcVGY=";
+  cargoHash = "sha256-PzixNYycRNz1+3ET7KCyIlYXmVJaJDx/ihWqLAapa0A=";
 
   buildInputs = [
     aws-lc
