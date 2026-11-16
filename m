From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gomuks-desktop: fix build for gomuks 26.11
Date: Mon, 16 Nov 2026 20:32:56 +0000
Message-ID: <589161.patch.2176920bcafc@nixpkgs.nixlore.dev>
In-Reply-To: <589161@nixpkgs.nixlore.dev>
References: <589161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589161/commits/2176920bcafcce2c0444760c69b339a93d49fe02
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomuks-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gomuks-desktop/package.nix b/pkgs/by-name/go/gomuks-desktop/package.nix
index 3addabb37884..48eca17da921 100644
--- a/pkgs/by-name/go/gomuks-desktop/package.nix
+++ b/pkgs/by-name/go/gomuks-desktop/package.nix
@@ -26,7 +26,7 @@ buildNpmPackage (finalAttrs: {
   npmBuildScript = "package";
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-w+/65kNUGPWat3ezh6vbsJQs0Q6wHJpaq3ofZtN9eEY=";
+  npmDepsHash = "sha256-jqELkoEY8SFXvZ1Awm4BDYXvcc365gxj90xme+TVIJI=";
 
   patches = [
     # allow specifying location of icons and gomuks-web binary at runtime
