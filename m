From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubescape: 4.0.17 -> 4.0.19
Date: Fri, 06 Nov 2026 08:13:04 +0000
Message-ID: <583912.patch.06a840f04a7a@nixpkgs.nixlore.dev>
In-Reply-To: <583912@nixpkgs.nixlore.dev>
References: <583912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583912/commits/06a840f04a7a592790608e9a7e00fe76256f55cb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kubescape/kubescape/releases/tag/v4.0.19
---
 pkgs/by-name/ku/kubescape/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ku/kubescape/package.nix b/pkgs/by-name/ku/kubescape/package.nix
index 2c469ae11774..f71102e2b3bb 100644
--- a/pkgs/by-name/ku/kubescape/package.nix
+++ b/pkgs/by-name/ku/kubescape/package.nix
@@ -1,26 +1,27 @@
 {
   lib,
   stdenv,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   git,
   installShellFiles,
   versionCheckHook,
 }:
-buildGoModule (finalAttrs: {
+
+buildGo127Module (finalAttrs: {
   pname = "kubescape";
-  version = "4.0.17";
+  version = "4.0.19";
 
   src = fetchFromGitHub {
     owner = "kubescape";
     repo = "kubescape";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yEcj1F7xuwkVUNvYzMaBQpsrOYd5CvBbMyUqgxTJ+kg=";
+    hash = "sha256-/g+Wof8KHc9l9enBpZCfrX6cgQzaFXIenbcZLTEeW28=";
     fetchSubmodules = true;
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-3KtguFYcLXPQAP1B1TooONFLaxcItTLtp/RZ7vjUAfg=";
+  vendorHash = "sha256-/+p/qo2f3t+VMZEjhg3b1iFLRJRE4iSilUgpn5jGSeY=";
 
   subPackages = [ "." ];
 
