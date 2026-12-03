From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cashu-cdk: 0.18.3 -> 0.18.4
Date: Thu, 03 Dec 2026 20:57:05 +0000
Message-ID: <597207.patch.5294348f5ad4@nixpkgs.nixlore.dev>
In-Reply-To: <597207@nixpkgs.nixlore.dev>
References: <597207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597207/commits/5294348f5ad48091a90ad7e254cb1adb205781b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cashu-cdk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cashu-cdk/package.nix b/pkgs/by-name/ca/cashu-cdk/package.nix
index af89e8ea89f6..183d1e58ee2d 100644
--- a/pkgs/by-name/ca/cashu-cdk/package.nix
+++ b/pkgs/by-name/ca/cashu-cdk/package.nix
@@ -16,7 +16,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cashu-cdk";
-  version = "0.18.3";
+  version = "0.18.4";
 
   __structuredAttrs = true;
 
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "cashubtc";
     repo = "cdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TzMKmLZtuSnjL+tw/nEPMAIxIl3iGJT62fa0w9eG6Cw=";
+    hash = "sha256-Wh68ptBdgUD9Lyxq0wPQtJDlU1kWv2z207U/P8n2BIo=";
   };
 
-  cargoHash = "sha256-IkGOISP+/d3KMbZJJGmjn95yF8kHU5r+I3kNX0T1ppE=";
+  cargoHash = "sha256-eqPKG3TRy1o/fhHA61m8fZUFLjqmWYsCFJu7gWrZGCw=";
 
   cargoBuildFlags = [
     "--package=cdk-cli"
