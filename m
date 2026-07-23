From: =?utf-8?q?Jos=C3=A9_Ribeiro?= <jribeiro@singlestore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] terragrunt: 1.1.1 -> 1.1.2
Date: Thu, 23 Jul 2026 00:14:24 +0000
Message-ID: <544720.patch.1426f9d3fb34@nixpkgs.nixlore.dev>
In-Reply-To: <544720@nixpkgs.nixlore.dev>
References: <544720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544720/commits/1426f9d3fb343eb50d4d3900e3c1e1a34e4c10bb
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gruntwork-io/terragrunt/compare/v1.1.1...v1.1.2

Changelog: https://github.com/gruntwork-io/terragrunt/releases/tag/v1.1.2
---
 pkgs/by-name/te/terragrunt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
index 692661ea729d..2a52d4c3f288 100644
--- a/pkgs/by-name/te/terragrunt/package.nix
+++ b/pkgs/by-name/te/terragrunt/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "terragrunt";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "gruntwork-io";
     repo = "terragrunt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MCtMcyY2Rbv173rbcoCKEpnW3LvK2n7uTPXfAH4X0vc=";
+    hash = "sha256-FzexCmOwZGqo1i2fhmEX+BlEB3S8/8vVKMUIsfymRrs=";
   };
 
   nativeBuildInputs = [
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
     make generate-mocks
   '';
 
-  vendorHash = "sha256-Jur6XJV35UpQKKynIe8bZ9M63uW+TY5VtPSLpO6aPuc=";
+  vendorHash = "sha256-H6NF/V0wzPSusq606+BvORYxJFdMSFGoD8bl++WdoFM=";
 
   excludedPackages = [ "test/flake" ];
 
