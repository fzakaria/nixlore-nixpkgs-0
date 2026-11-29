From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arity: 0.31.0 -> 0.32.0
Date: Sun, 29 Nov 2026 03:28:03 +0000
Message-ID: <594865.patch.3ac28fa9bd18@nixpkgs.nixlore.dev>
In-Reply-To: <594865@nixpkgs.nixlore.dev>
References: <594865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594865/commits/3ac28fa9bd186682463ca3c93a488b5203222500
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/arity/package.nix b/pkgs/by-name/ar/arity/package.nix
index d3cd9c9b9953..df032c23e8e5 100644
--- a/pkgs/by-name/ar/arity/package.nix
+++ b/pkgs/by-name/ar/arity/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "arity";
-  version = "0.31.0";
+  version = "0.32.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jolars";
     repo = "arity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qi0c+Ok16MaQSmsYf07gWq0Ueyo1RV3GuQu1GJpw8N0=";
+    hash = "sha256-94xRf0VDEs7UL/acsksDiMB+bbCxSLn4TvIXIEyqHE4=";
   };
 
-  cargoHash = "sha256-NWc1axXO1AWfchYr4Fa59b2ehGiz0eTDsTu4Lx994OA=";
+  cargoHash = "sha256-5VNG0lo74PaMW4acNQH9fzLX71VlXDB57gMrBAGcxOQ=";
 
   nativeBuildInputs = [
     installShellFiles
