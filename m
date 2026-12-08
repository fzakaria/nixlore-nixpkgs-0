From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cashu-cdk: 0.18.4 -> 0.18.7
Date: Tue, 08 Dec 2026 14:25:53 +0000
Message-ID: <599357.patch.a26c24a82775@nixpkgs.nixlore.dev>
In-Reply-To: <599357@nixpkgs.nixlore.dev>
References: <599357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599357/commits/a26c24a827754d17037c20e8d511881276ac424e
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cashu-cdk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cashu-cdk/package.nix b/pkgs/by-name/ca/cashu-cdk/package.nix
index 183d1e58ee2d..6214ab2ce835 100644
--- a/pkgs/by-name/ca/cashu-cdk/package.nix
+++ b/pkgs/by-name/ca/cashu-cdk/package.nix
@@ -16,7 +16,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cashu-cdk";
-  version = "0.18.4";
+  version = "0.18.7";
 
   __structuredAttrs = true;
 
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "cashubtc";
     repo = "cdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wh68ptBdgUD9Lyxq0wPQtJDlU1kWv2z207U/P8n2BIo=";
+    hash = "sha256-pdigSS2S0Z1yh5pYzO5+Fgn1xNcA5WKq2hRqENXoroA=";
   };
 
-  cargoHash = "sha256-eqPKG3TRy1o/fhHA61m8fZUFLjqmWYsCFJu7gWrZGCw=";
+  cargoHash = "sha256-uYK+KhoDEzZVkleoUvtc17f3QOiLZ1zUkXwDDp3Ga7M=";
 
   cargoBuildFlags = [
     "--package=cdk-cli"
