From: =?utf-8?q?Jos=C3=A9_Ribeiro?= <jribeiro@singlestore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] terragrunt: 1.1.0 -> 1.1.1
Date: Thu, 23 Jul 2026 00:14:23 +0000
Message-ID: <544720.patch.291ef7953a44@nixpkgs.nixlore.dev>
In-Reply-To: <544720@nixpkgs.nixlore.dev>
References: <544720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544720/commits/291ef7953a449bc6ea1c235b3496583a67ae9ebb
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gruntwork-io/terragrunt/compare/v1.1.0...v1.1.1

Changelog: https://github.com/gruntwork-io/terragrunt/releases/tag/v1.1.1
---
 pkgs/by-name/te/terragrunt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
index 70c3dd26871c..692661ea729d 100644
--- a/pkgs/by-name/te/terragrunt/package.nix
+++ b/pkgs/by-name/te/terragrunt/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "terragrunt";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "gruntwork-io";
     repo = "terragrunt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4XQrAhMTl+hBtDEx3INQAUCpIkjgw8VgEHsDFF3Y24w=";
+    hash = "sha256-MCtMcyY2Rbv173rbcoCKEpnW3LvK2n7uTPXfAH4X0vc=";
   };
 
   nativeBuildInputs = [
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
     make generate-mocks
   '';
 
-  vendorHash = "sha256-Iw5ij7+HdY0Er2KsU/sWorD9q4Tzs2imYlnCOwSAhX0=";
+  vendorHash = "sha256-Jur6XJV35UpQKKynIe8bZ9M63uW+TY5VtPSLpO6aPuc=";
 
   excludedPackages = [ "test/flake" ];
 
