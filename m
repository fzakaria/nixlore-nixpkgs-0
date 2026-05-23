From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] git-gamble: 2.14.2 -> 2.14.4
Date: Sat, 23 May 2026 19:57:30 +0000
Message-ID: <523453.patch.d855cc16b5eb@nixpkgs.nixlore.dev>
In-Reply-To: <523453@nixpkgs.nixlore.dev>
References: <523453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523453/commits/d855cc16b5eb1827a6b9ee8d394c8359d6f77072
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git-gamble.is-cool.dev/changelog/2.14.4.html
---
 pkgs/by-name/gi/git-gamble/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gi/git-gamble/package.nix b/pkgs/by-name/gi/git-gamble/package.nix
index 9283a6660d7f..80b21f663197 100644
--- a/pkgs/by-name/gi/git-gamble/package.nix
+++ b/pkgs/by-name/gi/git-gamble/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "git-gamble";
-  version = "2.14.2";
+  version = "2.14.4";
 
   src = fetchFromGitLab {
     owner = "pinage404";
     repo = "git-gamble";
-    rev = "version/${finalAttrs.version}";
-    hash = "sha256-UPiktBeMPZf9vrKz5XFyMzBJtxCe0ojJabeIwhyo9/g=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-DjwdoM9/W1UeD/XqVMXTyzjdcJLfHiAqRA3r//rkn1U=";
   };
 
-  cargoHash = "sha256-yMlb3c2V3NUFw/GDPyCqTCSz+YLn3F9wmeP12jTySCI=";
+  cargoHash = "sha256-X3kJT0pscCH9sQxV3NkX0hL2sccTJHgMj0UeIpJOWJ4=";
 
   nativeCheckInputs = [ gitMinimal ];
   preCheck = ''
@@ -56,7 +56,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
-      "version/(.*)"
+      "v(.*)"
     ];
   };
 
