From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpawolf: 1.2.0 -> 1.3.0
Date: Fri, 02 Oct 2026 22:54:07 +0000
Message-ID: <569609.patch.d87fe19f4626@nixpkgs.nixlore.dev>
In-Reply-To: <569609@nixpkgs.nixlore.dev>
References: <569609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569609/commits/d87fe19f46268e0ab99fb79888660b932e809ddc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wpawolf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wp/wpawolf/package.nix b/pkgs/by-name/wp/wpawolf/package.nix
index a4acbd983853..bbd0ff3ff1c0 100644
--- a/pkgs/by-name/wp/wpawolf/package.nix
+++ b/pkgs/by-name/wp/wpawolf/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wpawolf";
-  version = "1.2.0";
+  version = "1.3.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "StrongWind1";
     repo = "WPAWolf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uIwqUjrQyXKigOlZEpdz79dLMDSLBPywAlEI+EPtY7Q=";
+    hash = "sha256-P3egLaCq9TIDcI04aFhML1chbfbThHhkKQG0auYkmhs=";
   };
 
-  cargoHash = "sha256-RurWRGy5K1Y/XjdSLLkUEbOZhYdYf7MgEcQJGT07FXk=";
+  cargoHash = "sha256-RNZUoxj9aEABmbTwfz+EAa2SUu3Ogo11pFQsB+NxNfM=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
