From: "Jose Plana" <jose.plana.mario@telefonica.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terragrunt: 0.86.3 -> 0.87.6
Date: Thu, 25 Sep 2025 07:49:14 +0000
Message-ID: <445970.patch.d4c94f5e574b@nixpkgs.nixlore.dev>
In-Reply-To: <445970@nixpkgs.nixlore.dev>
References: <445970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445970/commits/d4c94f5e574b725bf61c544427041dac2ebd4699
X-GitHub-Login: jplana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gruntwork-io/terragrunt/compare/v0.87.5...v0.87.6

Changelog: https://github.com/gruntwork-io/terragrunt/releases/tag/v0.87.6
---
 pkgs/by-name/te/terragrunt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
index e06d140d7c0c..de175eb4b069 100644
--- a/pkgs/by-name/te/terragrunt/package.nix
+++ b/pkgs/by-name/te/terragrunt/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGo125Module (finalAttrs: {
   pname = "terragrunt";
-  version = "0.86.3";
+  version = "0.87.6";
 
   src = fetchFromGitHub {
     owner = "gruntwork-io";
     repo = "terragrunt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sa0Jp9Lb6ECboYDySJcFx6eQDtpChnrIxcCo0UYdhuY=";
+    hash = "sha256-WaTmCC7E88UQHpHl1ePUPMyjy/tMNMTFpk6m+bJfO1k=";
   };
 
   nativeBuildInputs = [
@@ -25,7 +25,7 @@ buildGo125Module (finalAttrs: {
     make generate-mocks
   '';
 
-  vendorHash = "sha256-X6lF18eIn5PtBH48rgxuSJfj5QiML1Bi1330PUDEsOs=";
+  vendorHash = "sha256-HE2BDUO9gpsGQ8YaABjEx6LRcZo+436B/dh00Od2P7w=";
 
   doCheck = false;
 
