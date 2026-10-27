From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] gomuks-desktop: fix build for gomuks 26.10
Date: Tue, 27 Oct 2026 20:15:57 +0000
Message-ID: <579776.patch.5345fc89e058@nixpkgs.nixlore.dev>
In-Reply-To: <579776@nixpkgs.nixlore.dev>
References: <579776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579776/commits/5345fc89e058dc6c8cbdbaf48d7d70f8d1c80a64
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0a32f7b0126b01fc51cca48d2642cb788c68b155)
---
 pkgs/by-name/go/gomuks-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gomuks-desktop/package.nix b/pkgs/by-name/go/gomuks-desktop/package.nix
index 758811da585f..3addabb37884 100644
--- a/pkgs/by-name/go/gomuks-desktop/package.nix
+++ b/pkgs/by-name/go/gomuks-desktop/package.nix
@@ -26,7 +26,7 @@ buildNpmPackage (finalAttrs: {
   npmBuildScript = "package";
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-eAQev2MSzweUVofoLceFCrL1OMsqYXmegpHKgJwHDXA=";
+  npmDepsHash = "sha256-w+/65kNUGPWat3ezh6vbsJQs0Q6wHJpaq3ofZtN9eEY=";
 
   patches = [
     # allow specifying location of icons and gomuks-web binary at runtime
