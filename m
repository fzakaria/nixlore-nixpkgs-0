From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terragrunt: 1.2.1 -> 1.2.2
Date: Tue, 24 Nov 2026 09:31:13 +0000
Message-ID: <592505.patch.483628876475@nixpkgs.nixlore.dev>
In-Reply-To: <592505@nixpkgs.nixlore.dev>
References: <592505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592505/commits/483628876475e731a3f3377a314330fb8f507cb4
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gruntwork-io/terragrunt/compare/v1.2.1...v1.2.2

Changelog: https://github.com/gruntwork-io/terragrunt/releases/tag/v1.2.2
---
 pkgs/by-name/te/terragrunt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
index 5fd5a76ebcd9..06d0eea3b87b 100644
--- a/pkgs/by-name/te/terragrunt/package.nix
+++ b/pkgs/by-name/te/terragrunt/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "terragrunt";
-  version = "1.2.1";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "gruntwork-io";
     repo = "terragrunt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/SCmPpso/ERvSqfuim8HvxHTIf9FtO4uIJUGzs9ZmqI=";
+    hash = "sha256-NYyfJJQwUC+KpPh5z6h25qPNBA57DrcXKBACSfrkhe4=";
   };
 
   nativeBuildInputs = [
@@ -26,7 +26,7 @@ buildGo127Module (finalAttrs: {
     make generate-mocks
   '';
 
-  vendorHash = "sha256-Ky0zyRPmbIVBQfTxtvQnerPH0nMHBmYSVy2YI3gNsxE=";
+  vendorHash = "sha256-hXNED6ChUSRMGWTOfpIw0O/Ru5B2qwEFPVDA5iU9GuU=";
 
   excludedPackages = [ "test/flake" ];
 
