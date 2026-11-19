From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omniroute: 3.8.53 -> 3.8.54
Date: Thu, 19 Nov 2026 15:23:15 +0000
Message-ID: <590496.patch.dc5367ff47b4@nixpkgs.nixlore.dev>
In-Reply-To: <590496@nixpkgs.nixlore.dev>
References: <590496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590496/commits/dc5367ff47b4230a16d1ac45c04532ca2cda9daa
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omniroute/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omniroute/package.nix b/pkgs/by-name/om/omniroute/package.nix
index 534c72f1bfef..ae3bb7570f6e 100644
--- a/pkgs/by-name/om/omniroute/package.nix
+++ b/pkgs/by-name/om/omniroute/package.nix
@@ -20,7 +20,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "omniroute";
-  version = "3.8.53";
+  version = "3.8.54";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -28,7 +28,7 @@ buildNpmPackage (finalAttrs: {
     owner = "cheaper-inference";
     repo = "OmniRoute";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+ImTZzi10hvj02qTWlO9J0XF6Y95JHUSFUHv/wdCddQ=";
+    hash = "sha256-KDxELGSEZx33UPTykC2Fh5t3BAvrcCoSWwEiA1qEuvc=";
   };
 
   patches = [
@@ -42,7 +42,7 @@ buildNpmPackage (finalAttrs: {
   ];
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-+0Fo13X8JzFLS+KZNl3Gs2yEFsq6jXTKSu2XxO3F93M=";
+  npmDepsHash = "sha256-j4FY5YaIN+PqI1BurtfI5DRdQif3tKIsTpthOo+7A/Q=";
 
   env = {
     # Prevent onnxruntime-node to download GPU support files
