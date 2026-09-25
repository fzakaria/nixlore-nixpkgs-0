From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pulumi: 3.263.0 -> 3.268.0
Date: Fri, 25 Sep 2026 09:33:53 +0000
Message-ID: <566778.patch.734ea17e5092@nixpkgs.nixlore.dev>
In-Reply-To: <566778@nixpkgs.nixlore.dev>
References: <566778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566778/commits/734ea17e5092c19ce2f7a19bbe59bac147d7a6c4
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi/package.nix                       | 6 +++---
 pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix     | 2 +-
 pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix | 2 +-
 pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix | 2 +-
 4 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/package.nix b/pkgs/by-name/pu/pulumi/package.nix
index aa1b17427a5b..1e7dfd7fa8a3 100644
--- a/pkgs/by-name/pu/pulumi/package.nix
+++ b/pkgs/by-name/pu/pulumi/package.nix
@@ -17,18 +17,18 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pulumi";
-  version = "3.263.0";
+  version = "3.268.0";
 
   src = fetchFromGitHub {
     owner = "pulumi";
     repo = "pulumi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rQGmzW8RnVLpyxNs03kL4mSg/1tIvw8f4T2jGZ+khnQ=";
+    hash = "sha256-b3dWvPxaOfpreVEHZ3SxgWo5XEZGr/NrPZRwFL443zQ=";
     # Some tests rely on checkout directory name
     name = "pulumi";
   };
 
-  vendorHash = "sha256-6BR4KFM5DkGwqIW4omRZHsq2AfJ9/r0gr6qxtKXFxc8=";
+  vendorHash = "sha256-BkSrtTfrpTuC05aTsgH+wOwdLYudYT7/NvPgQMOInVU=";
 
   sourceRoot = "${finalAttrs.src.name}/pkg";
 
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix
index 617b00d41e70..ff2baf8ea62b 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix
@@ -9,7 +9,7 @@ buildGoModule (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/sdk/go/pulumi-language-go";
 
-  vendorHash = "sha256-yKW2XGjNVFPBhM63odkSx8953HTwDz0aeDK9icIJ5YQ=";
+  vendorHash = "sha256-3W8ophvB7o0yH9wVjDMOfkvCEloMYFu7bBld3vO02FE=";
 
   ldflags = [
     "-s"
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
index 60b92210112a..6e876aa6c53a 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
@@ -12,7 +12,7 @@ buildGoModule (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/sdk/nodejs/cmd/pulumi-language-nodejs";
 
-  vendorHash = "sha256-z5DBSC+61DGgrgMe/YhtNz/qlxf3NTy8y9fkWBadNCg=";
+  vendorHash = "sha256-GYgs77mevouemfGfjqZ6buejEZMNybSLRWhwlAa17aE=";
 
   ldflags = [
     "-s"
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
index 16ce0078a0e2..c2dd7936c680 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
@@ -12,7 +12,7 @@ buildGoModule (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/sdk/python/cmd/pulumi-language-python";
 
-  vendorHash = "sha256-nm9749kcfio/q2Y5XxqdiQ8IwLP/2jjZOEBF9SCyJAA=";
+  vendorHash = "sha256-BOUv5EtgAA6/56GVQr8Em8HQ61hAgk3qvI1Dp4bH+KM=";
 
   ldflags = [
     "-s"
