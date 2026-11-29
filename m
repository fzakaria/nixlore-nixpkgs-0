From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reproto: 0.3.6 -> 0.4.0
Date: Sun, 29 Nov 2026 19:34:52 +0000
Message-ID: <595186.patch.0e2f91db6d4d@nixpkgs.nixlore.dev>
In-Reply-To: <595186@nixpkgs.nixlore.dev>
References: <595186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595186/commits/0e2f91db6d4d8b85a80407da67b92b6a6f917817
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reproto/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/reproto/package.nix b/pkgs/by-name/re/reproto/package.nix
index 01634beceea8..e6400cab5e58 100644
--- a/pkgs/by-name/re/reproto/package.nix
+++ b/pkgs/by-name/re/reproto/package.nix
@@ -16,14 +16,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "reproto";
-  version = "0.3.6";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "douzebis";
     repo = "prototools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PTOmgGRMhMrss2HBwgLp7ub7uNVncNVkT63W+7wqk3U=";
+    hash = "sha256-zE8jDoPISjJg56cRjs0LJDDBQv9dWYAryg29RpZLsZU=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/reproto";
@@ -88,7 +88,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # from here.
     cargoDeps = rustPlatform.fetchCargoVendor {
       inherit (finalAttrs) pname version src;
-      hash = "sha256-aHobnBJJWsMem2oehd8pNwlrXHdjnY/it20mGK9+N2s=";
+      hash = "sha256-0r9goxXjNTPSdktSC7moIg39okYVFwEpoKwmSfQV23U=";
     };
     # Only v-prefixed release tags
     updateScript = nix-update-script {
