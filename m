From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gomuks-desktop: fix build for gomuks 26.10
Date: Sat, 17 Oct 2026 05:25:39 +0000
Message-ID: <575134.patch.0a32f7b0126b@nixpkgs.nixlore.dev>
In-Reply-To: <575134@nixpkgs.nixlore.dev>
References: <575134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575134/commits/0a32f7b0126b01fc51cca48d2642cb788c68b155
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
