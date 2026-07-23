From: =?utf-8?q?Jos=C3=A9_Ribeiro?= <jribeiro@singlestore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] terragrunt: 1.0.8 -> 1.1.0
Date: Thu, 23 Jul 2026 00:14:22 +0000
Message-ID: <544720.patch.a4760c5b7fe6@nixpkgs.nixlore.dev>
In-Reply-To: <544720@nixpkgs.nixlore.dev>
References: <544720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544720/commits/a4760c5b7fe61f36a659ea29b78284d327452f2e
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gruntwork-io/terragrunt/compare/v1.0.8...v1.1.0

Changelog: https://github.com/gruntwork-io/terragrunt/releases/tag/v1.1.0
---
 pkgs/by-name/te/terragrunt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
index c7dd87ca8c01..70c3dd26871c 100644
--- a/pkgs/by-name/te/terragrunt/package.nix
+++ b/pkgs/by-name/te/terragrunt/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "terragrunt";
-  version = "1.0.8";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "gruntwork-io";
     repo = "terragrunt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LK6WMYcOfQR5Qp7ivkx5A3hpsU+r5VrxIg+1Gum+Kxw=";
+    hash = "sha256-4XQrAhMTl+hBtDEx3INQAUCpIkjgw8VgEHsDFF3Y24w=";
   };
 
   nativeBuildInputs = [
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
     make generate-mocks
   '';
 
-  vendorHash = "sha256-ilgZ8rzYtaol7q5qNSiA81oBMnpdckNtlYfvmT7ZOcM=";
+  vendorHash = "sha256-Iw5ij7+HdY0Er2KsU/sWorD9q4Tzs2imYlnCOwSAhX0=";
 
   excludedPackages = [ "test/flake" ];
 
