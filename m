From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] function-runner: 9.2.3 -> 9.2.4
Date: Thu, 03 Dec 2026 22:26:41 +0000
Message-ID: <597237.patch.b1179bbe8028@nixpkgs.nixlore.dev>
In-Reply-To: <597237@nixpkgs.nixlore.dev>
References: <597237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597237/commits/b1179bbe8028f0d5635a4ef17068ca05042f310c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4ad92793733b6f80e837a475f3be5b83c04e8051)
---
 pkgs/by-name/fu/function-runner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fu/function-runner/package.nix b/pkgs/by-name/fu/function-runner/package.nix
index e8f091974d77..f148e42bfe43 100644
--- a/pkgs/by-name/fu/function-runner/package.nix
+++ b/pkgs/by-name/fu/function-runner/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "function-runner";
-  version = "9.2.3";
+  version = "9.2.4";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Shopify";
     repo = "function-runner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3oXz9o9riY8P0dAdBMJzRE7FEP3janrfBLLff1J9Lu0=";
+    hash = "sha256-5Xr1JPF4XhoE4SWgQj42UB+I+tagc1/xS1LFTbup7GU=";
   };
 
-  cargoHash = "sha256-31X0+7RJcpw4O8SZISQpzN/r7OOcrR8XOYlSSQwvxsU=";
+  cargoHash = "sha256-XAPd6tMrd3bBC80rprABxPMol8GJ01OignJq8keBa3E=";
 
   nativeBuildInputs = [
     pkg-config
