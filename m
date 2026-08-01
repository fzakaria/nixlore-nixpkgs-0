From: "yaaaarn" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotofetch: 0.2.22 -> 0.2.23
Date: Sat, 01 Aug 2026 11:47:26 +0000
Message-ID: <548061.patch.2219ec2a93aa@nixpkgs.nixlore.dev>
In-Reply-To: <548061@nixpkgs.nixlore.dev>
References: <548061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548061/commits/2219ec2a93aaa1f0ed20e5bacfef0593425a2642
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kotofetch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kotofetch/package.nix b/pkgs/by-name/ko/kotofetch/package.nix
index e8a25ccea7b0..ffa1d0e151d5 100644
--- a/pkgs/by-name/ko/kotofetch/package.nix
+++ b/pkgs/by-name/ko/kotofetch/package.nix
@@ -6,7 +6,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kotofetch";
-  version = "0.2.22";
+  version = "0.2.23";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "hxpe-dev";
     repo = "kotofetch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aY8HRKSHLQKjl4b7v5q3SeNMc+GJPnE2XVrEsl+nGR0=";
+    hash = "sha256-mW0oMrmDUn8qsCCu870z6zS3szGVyCU4wnSytH6DkUE=";
   };
 
-  cargoHash = "sha256-r36x/I/RaIWFEoDYXf3edpLeqGvEyozhT4EuCTSEe/k=";
+  cargoHash = "sha256-g5SLS6PpcRNm1zcHkX8pvqk7s2yQ+zUAjp4CSCq/U/o=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
