From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] databricks-cli: 1.20.0 -> 1.22.1
Date: Thu, 22 Oct 2026 19:23:07 +0000
Message-ID: <577502.patch.6e43f7c785ec@nixpkgs.nixlore.dev>
In-Reply-To: <577502@nixpkgs.nixlore.dev>
References: <577502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577502/commits/6e43f7c785eceb4b598e7de0918d40228ec1be80
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/databricks/cli/compare/v1.20.0...v1.22.1

Changelog: https://github.com/databricks/cli/releases/tag/v1.22.1
---
 pkgs/by-name/da/databricks-cli/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
index 1b31ee86bba7..3916770e9a63 100644
--- a/pkgs/by-name/da/databricks-cli/package.nix
+++ b/pkgs/by-name/da/databricks-cli/package.nix
@@ -1,15 +1,15 @@
 {
   lib,
-  buildGoModule,
+  buildGoLatestModule,
   fetchFromGitHub,
   gitMinimal,
   python3,
   versionCheckHook,
   nix-update-script,
 }:
-buildGoModule (finalAttrs: {
+buildGoLatestModule (finalAttrs: {
   pname = "databricks-cli";
-  version = "1.20.0";
+  version = "1.22.1";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ buildGoModule (finalAttrs: {
     owner = "databricks";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RFtDUvoJskKikLQyunVo5DN0Hr5s/hlKjgl8Y+c2W48=";
+    hash = "sha256-HtFTeQqCgrKYX7sdh+pGJJw3PD4Q3PGWTDXjdMwPr94=";
   };
 
-  vendorHash = "sha256-moXbF1k1zg5DwVxysaK0ULYx7Ldh4V7SBt9PXI4NAdk=";
+  vendorHash = "sha256-DIWYP72gchuhwCfP6kOW6WcIcjhAPumZLIVJ5+bcVuE=";
 
   subPackages = [ "." ];
 
