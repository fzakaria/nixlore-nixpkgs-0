From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basalt: 0.13.0 -> 0.14.0
Date: Wed, 25 Nov 2026 18:37:57 +0000
Message-ID: <593219.patch.f6dd990f656a@nixpkgs.nixlore.dev>
In-Reply-To: <593219@nixpkgs.nixlore.dev>
References: <593219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593219/commits/f6dd990f656a3f2e798ec2ef6903141216fd2354
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basalt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/basalt/package.nix b/pkgs/by-name/ba/basalt/package.nix
index 4191330691c8..0e13a26f6e30 100644
--- a/pkgs/by-name/ba/basalt/package.nix
+++ b/pkgs/by-name/ba/basalt/package.nix
@@ -7,7 +7,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "basalt";
-  version = "0.13.0";
+  version = "0.14.0";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "erikjuhani";
     repo = "basalt";
     tag = "basalt/v${finalAttrs.version}";
-    hash = "sha256-6iPM2Q5XwBxprEKAQhJC+QMYYzitIItRXI5hVAMbiy8=";
+    hash = "sha256-befW+AvSuKyJb53iLqhpxEEb262O8E5epObFMWnx1GE=";
   };
 
-  cargoHash = "sha256-UpuPYM5WOSvLbJGAxlLdqFvNSHxo1puAzBpRT4yVy0A=";
+  cargoHash = "sha256-l+5eMw79ZX2jca3YyQjsJzA1BYNUfFALgHbgXb63Ehk=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
