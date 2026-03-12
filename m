From: "Michael Utz" <michael@theutz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chore: upgrade watchexec to 2.5.0
Date: Thu, 12 Mar 2026 10:12:56 +0000
Message-ID: <499202.patch.0efa8fb686c5@nixpkgs.nixlore.dev>
In-Reply-To: <499202@nixpkgs.nixlore.dev>
References: <499202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499202/commits/0efa8fb686c5e17314ee9fd9bb14091c5027427d
X-GitHub-Login: theutz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watchexec/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/watchexec/package.nix b/pkgs/by-name/wa/watchexec/package.nix
index d3553f90056f..46260e06365e 100644
--- a/pkgs/by-name/wa/watchexec/package.nix
+++ b/pkgs/by-name/wa/watchexec/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "watchexec";
-  version = "2.3.2";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "watchexec";
     repo = "watchexec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BJRvz3rFLaOCNhOsEo0rSOgB9BCJ2LMB9XEw8RBWXXs=";
+    hash = "sha256-QXoqRJl4eLBE2rmOBvAhlBRE4OavvEWpGMKlBrxwbaU=";
   };
 
-  cargoHash = "sha256-VtSRC4lyjMo2O9dNbVllcDEx08zQWJMQmQ/2bNMup6U=";
+  cargoHash = "sha256-svDmGwI7YYbGdI5/TMJGPo0wVgBF6aDec9C3fYsHxYQ=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -55,6 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       michalrus
       prince213
+      theutz
     ];
     mainProgram = "watchexec";
   };
