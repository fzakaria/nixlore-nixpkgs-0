From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-ci-verify: 2.11.12 -> 2.11.14
Date: Sat, 07 Nov 2026 06:56:42 +0000
Message-ID: <584311.patch.750108a6f455@nixpkgs.nixlore.dev>
In-Reply-To: <584311@nixpkgs.nixlore.dev>
References: <584311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584311/commits/750108a6f455bf6bd4bab46c9c150cb9ccd72dbb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-ci-verify/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-ci-verify/package.nix b/pkgs/by-name/gi/gitlab-ci-verify/package.nix
index ac5eda13754d..76f51966a4a3 100644
--- a/pkgs/by-name/gi/gitlab-ci-verify/package.nix
+++ b/pkgs/by-name/gi/gitlab-ci-verify/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-ci-verify";
-  version = "2.11.12";
+  version = "2.11.14";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -17,7 +17,7 @@ buildGoModule (finalAttrs: {
     owner = "timo-reymann";
     repo = "gitlab-ci-verify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m1sc/k11xLBy4wdDcD3NoCrGC8ggDvINtL/8E71YeOY=";
+    hash = "sha256-+il8saPB2nTDeGJmQ+gzlYx4bdBUDqFcBRXd/nlafxg=";
     fetchSubmodules = true;
     leaveDotGit = true;
     postFetch = ''
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-x282G+KDcyBjPiHLcU6q5bajZbJTvgRqUIpNFWUz/uc=";
+  vendorHash = "sha256-mlmEoRxZ5lVPClyN8mz0nEtoZtyH8+2UqoB1E7FJfQ8=";
 
   ldflags = [
     "-s"
