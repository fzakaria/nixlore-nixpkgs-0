From: =?utf-8?q?Jos=C3=A9_Ribeiro?= <jribeiro@singlestore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] terragrunt: 1.0.7 -> 1.0.8
Date: Thu, 23 Jul 2026 00:14:21 +0000
Message-ID: <544720.patch.b9edbb681408@nixpkgs.nixlore.dev>
In-Reply-To: <544720@nixpkgs.nixlore.dev>
References: <544720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544720/commits/b9edbb68140804a01c04905458fcb7e93f169531
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gruntwork-io/terragrunt/compare/v1.0.7...v1.0.8

Changelog: https://github.com/gruntwork-io/terragrunt/releases/tag/v1.0.8
---
 pkgs/by-name/te/terragrunt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
index 217aeab50fe9..c7dd87ca8c01 100644
--- a/pkgs/by-name/te/terragrunt/package.nix
+++ b/pkgs/by-name/te/terragrunt/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "terragrunt";
-  version = "1.0.7";
+  version = "1.0.8";
 
   src = fetchFromGitHub {
     owner = "gruntwork-io";
     repo = "terragrunt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C0YKidNZ8qGCv9gf44SPHh6FikvqQh6dhwbCgIkYhuc=";
+    hash = "sha256-LK6WMYcOfQR5Qp7ivkx5A3hpsU+r5VrxIg+1Gum+Kxw=";
   };
 
   nativeBuildInputs = [
