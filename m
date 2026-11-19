From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-ci-verify: 2.11.14 -> 2.11.15
Date: Thu, 19 Nov 2026 09:42:24 +0000
Message-ID: <590307.patch.a7fbd31b0fba@nixpkgs.nixlore.dev>
In-Reply-To: <590307@nixpkgs.nixlore.dev>
References: <590307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590307/commits/a7fbd31b0fbadad1408aefc85111639d64f0f6d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-ci-verify/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-ci-verify/package.nix b/pkgs/by-name/gi/gitlab-ci-verify/package.nix
index 76f51966a4a3..fa5e139de909 100644
--- a/pkgs/by-name/gi/gitlab-ci-verify/package.nix
+++ b/pkgs/by-name/gi/gitlab-ci-verify/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-ci-verify";
-  version = "2.11.14";
+  version = "2.11.15";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -17,7 +17,7 @@ buildGoModule (finalAttrs: {
     owner = "timo-reymann";
     repo = "gitlab-ci-verify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+il8saPB2nTDeGJmQ+gzlYx4bdBUDqFcBRXd/nlafxg=";
+    hash = "sha256-nczWqC68TIqpYNyyiK5DaGQGHpQAT/+Nxe6UTVEF87g=";
     fetchSubmodules = true;
     leaveDotGit = true;
     postFetch = ''
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-mlmEoRxZ5lVPClyN8mz0nEtoZtyH8+2UqoB1E7FJfQ8=";
+  vendorHash = "sha256-RVliyRO9r1qz8y8a8hNIKW546ntw6wg3uRfskIzHmCU=";
 
   ldflags = [
     "-s"
