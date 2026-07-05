From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] js-beautify: 1.15.4 -> 2.0.3
Date: Sun, 05 Jul 2026 21:35:14 +0000
Message-ID: <538791.patch.870ed1103f08@nixpkgs.nixlore.dev>
In-Reply-To: <538791@nixpkgs.nixlore.dev>
References: <538791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538791/commits/870ed1103f080e153e24e82f501ca93c1b8f98b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/js-beautify/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/js/js-beautify/package.nix b/pkgs/by-name/js/js-beautify/package.nix
index 8ddafc3eed9e..ad5af5631ce4 100644
--- a/pkgs/by-name/js/js-beautify/package.nix
+++ b/pkgs/by-name/js/js-beautify/package.nix
@@ -8,13 +8,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "js-beautify";
-  version = "1.15.4";
+  version = "2.0.3";
 
   src = fetchFromGitHub {
     owner = "beautifier";
     repo = "js-beautify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7heFAt8ArwBox0R2UFAYyzqyARPLnVtlWmPr0txuxOM=";
+    hash = "sha256-Qp9ZYHEdWgjTwvnPScCQOId/SQU/d1z+75UY61Kj8kc=";
   };
 
   dontNpmBuild = true;
@@ -34,7 +34,7 @@ buildNpmPackage (finalAttrs: {
     runHook postBuild
   '';
 
-  npmDepsHash = "sha256-Tr8kYawvPBt+jC7SW8dnKJVWynQyOpKbRD8yd+qbvIs=";
+  npmDepsHash = "sha256-TyercBuuaZWVg+F89s90eOvDCMloDWPMnUQwoPG4Ixg=";
 
   passthru.updateScript = nix-update-script { };
 
