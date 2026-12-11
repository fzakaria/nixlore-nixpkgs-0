From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-pup: 3.2.0 -> 3.2.1
Date: Fri, 11 Dec 2026 07:24:20 +0000
Message-ID: <600649.patch.88689aad6dd8@nixpkgs.nixlore.dev>
In-Reply-To: <600649@nixpkgs.nixlore.dev>
References: <600649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600649/commits/88689aad6dd851efcb8d6bd136d60082d0b464e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datadog-pup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/datadog-pup/package.nix b/pkgs/by-name/da/datadog-pup/package.nix
index 17f8ca82b4ce..8913d0083a38 100644
--- a/pkgs/by-name/da/datadog-pup/package.nix
+++ b/pkgs/by-name/da/datadog-pup/package.nix
@@ -15,7 +15,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "datadog-pup";
-  version = "3.2.0";
+  version = "3.2.1";
 
   __structuredAttrs = true;
 
@@ -23,10 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "DataDog";
     repo = "pup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-B2GdEYgqOFNG5BrBI8PDFB4IWFv9fSCqqKUYrjSjvFE=";
+    hash = "sha256-tgtja0cdQdur2ui5TDgXiyy50dGAwV375FVzPFxCd4c=";
   };
 
-  cargoHash = "sha256-zZV93LAnP6uuiLWWN0sFevth8ytIBuxJbzpc+9L+3Ug=";
+  cargoHash = "sha256-WDJBcOER2/G0O6lcYPTORKnWySHllj+MJLgUvI7xZKg=";
 
   postPatch = ''
     # Set SSL_CERT_FILE again after clearing the environment in these test, otherwise they fail
