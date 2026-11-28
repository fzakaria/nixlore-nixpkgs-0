From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kimai: 2.72.0 -> 2.73.0
Date: Sat, 28 Nov 2026 00:21:47 +0000
Message-ID: <594402.patch.1aa2329e0f32@nixpkgs.nixlore.dev>
In-Reply-To: <594402@nixpkgs.nixlore.dev>
References: <594402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594402/commits/1aa2329e0f3243a16e3aab41e9e2b2f0f423a2bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kimai/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
index 0f80d0e79703..55a41a5fa5ad 100644
--- a/pkgs/by-name/ki/kimai/package.nix
+++ b/pkgs/by-name/ki/kimai/package.nix
@@ -7,13 +7,13 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "kimai";
-  version = "2.72.0";
+  version = "2.73.0";
 
   src = fetchFromGitHub {
     owner = "kimai";
     repo = "kimai";
     tag = finalAttrs.version;
-    hash = "sha256-AlX0ihS1k+s6IruJGOzf/XGLdWvs7bBFW/05oeELWZ4=";
+    hash = "sha256-Gvxh1cSLLCrna3eY+PmvDDMa23PL4Dq6vaOXT4TAyek=";
   };
 
   php = php.buildEnv {
@@ -38,7 +38,7 @@ php.buildComposerProject2 (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-/A+z5lqrWG+839wFsnt6DSem6h+07c/jhBSbqIbmbhs=";
+  vendorHash = "sha256-co/waQKe8Se5k8r+MovxkeIfampQIsdxcj28dfTUE8k=";
 
   composerNoPlugins = false;
   postInstall = ''
