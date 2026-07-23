From: =?utf-8?q?Jos=C3=A9_Ribeiro?= <jribeiro@singlestore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] terragrunt: 1.0.4 -> 1.0.5
Date: Thu, 23 Jul 2026 00:14:18 +0000
Message-ID: <544720.patch.100994556cab@nixpkgs.nixlore.dev>
In-Reply-To: <544720@nixpkgs.nixlore.dev>
References: <544720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544720/commits/100994556cabb6ade221edbf8d6271920d6cf03b
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gruntwork-io/terragrunt/releases/tag/v1.0.5
---
 pkgs/by-name/te/terragrunt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
index 185cdfd8d26f..2a0a5fde84fd 100644
--- a/pkgs/by-name/te/terragrunt/package.nix
+++ b/pkgs/by-name/te/terragrunt/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "terragrunt";
-  version = "1.0.4";
+  version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "gruntwork-io";
     repo = "terragrunt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uOX+PTNL6VPu+QN9RiWNonV+WRWYNEadRLvljy49M5Q=";
+    hash = "sha256-HKxWRAawT/r081ww/AoVtVDD43XxEPSRx8GCrIB/cYc=";
   };
 
   nativeBuildInputs = [
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
     make generate-mocks
   '';
 
-  vendorHash = "sha256-LqkHHkX1kMuF4XtpxFPc6Xwas4B+jSMfMxSyv1nzerc=";
+  vendorHash = "sha256-h1DrVYR8Ob1VVV8g3jbxZWAvyOhS4oNlkktZMdhRXmI=";
 
   excludedPackages = [ "test/flake" ];
 
