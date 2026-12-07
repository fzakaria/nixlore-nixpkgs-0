From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kimai: 2.73.0 -> 2.74.0
Date: Mon, 07 Dec 2026 22:37:15 +0000
Message-ID: <598983.patch.f7bea4cdaed6@nixpkgs.nixlore.dev>
In-Reply-To: <598983@nixpkgs.nixlore.dev>
References: <598983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598983/commits/f7bea4cdaed6a8bc74d810a11e15559d7413d901
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kimai/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
index 55a41a5fa5ad..bfc2de0ceb74 100644
--- a/pkgs/by-name/ki/kimai/package.nix
+++ b/pkgs/by-name/ki/kimai/package.nix
@@ -7,13 +7,13 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "kimai";
-  version = "2.73.0";
+  version = "2.74.0";
 
   src = fetchFromGitHub {
     owner = "kimai";
     repo = "kimai";
     tag = finalAttrs.version;
-    hash = "sha256-Gvxh1cSLLCrna3eY+PmvDDMa23PL4Dq6vaOXT4TAyek=";
+    hash = "sha256-YeoeMBHi3eJ3DBIyNT/kEeJMUr+oyUCWaCEeYx8HCXQ=";
   };
 
   php = php.buildEnv {
@@ -38,7 +38,7 @@ php.buildComposerProject2 (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-co/waQKe8Se5k8r+MovxkeIfampQIsdxcj28dfTUE8k=";
+  vendorHash = "sha256-0xQ0s5rrX6x9XwNUWKnWlUn9V978kEfUSJ1DPGVcmOQ=";
 
   composerNoPlugins = false;
   postInstall = ''
