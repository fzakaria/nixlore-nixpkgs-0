From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kimai: 2.70.2 -> 2.72.0
Date: Mon, 16 Nov 2026 13:40:27 +0000
Message-ID: <589021.patch.01e158db4306@nixpkgs.nixlore.dev>
In-Reply-To: <589021@nixpkgs.nixlore.dev>
References: <589021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589021/commits/01e158db430608e061c295602078735a226489fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kimai/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
index 3714adf417e6..0f80d0e79703 100644
--- a/pkgs/by-name/ki/kimai/package.nix
+++ b/pkgs/by-name/ki/kimai/package.nix
@@ -7,13 +7,13 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "kimai";
-  version = "2.70.2";
+  version = "2.72.0";
 
   src = fetchFromGitHub {
     owner = "kimai";
     repo = "kimai";
     tag = finalAttrs.version;
-    hash = "sha256-u5NjSChVD4iWQ4E3sFvAOCr45Laz5hAPdwXQ6TrTNR0=";
+    hash = "sha256-AlX0ihS1k+s6IruJGOzf/XGLdWvs7bBFW/05oeELWZ4=";
   };
 
   php = php.buildEnv {
@@ -38,7 +38,7 @@ php.buildComposerProject2 (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-PvUUh0aUusmZdLsrRylU4et2WH9fFa4+cmq9efnh858=";
+  vendorHash = "sha256-/A+z5lqrWG+839wFsnt6DSem6h+07c/jhBSbqIbmbhs=";
 
   composerNoPlugins = false;
   postInstall = ''
