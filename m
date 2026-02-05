From: "vmlane" <vmlane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] herdr-desktop: 0.1.20 -> 0.1.21
Date: Thu, 05 Feb 2026 16:52:52 +0000
Message-ID: <487343.patch.d5487c5f4c93@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/d5487c5f4c93a15da9889b6d338dbf408a4265b7
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/herdr-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/he/herdr-desktop/package.nix b/pkgs/by-name/he/herdr-desktop/package.nix
index fa1a0e49dfe8..a6cb643f7cba 100644
--- a/pkgs/by-name/he/herdr-desktop/package.nix
+++ b/pkgs/by-name/he/herdr-desktop/package.nix
@@ -33,7 +33,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "herdr-desktop";
-  version = "0.1.20";
+  version = "0.1.21";
 
   __structuredAttrs = true;
 
@@ -42,10 +42,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "herdr-app";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-8W9n2DqsIWNDKSKEl9UyW1g81nLw/O4UgGqODqffLk0=";
+    hash = "sha256-u9E+FTT43D1nOgHU1htZbwM8xqe7VrI2iyqVLNSBNlc=";
   };
 
-  cargoHash = "sha256-ppyJ74xOUZKgyooWfIycTFKfdXcWMFebrvklCYjLw3I=";
+  cargoHash = "sha256-o+FGd+1LlDLYLSI7ijxaXsqexUElvsDk0S8OSzGzXyo=";
 
   # zig.fetchDeps fails in the Darwin sandbox with CertificateBundleLoadFailure:
   # Zig reads its root certificates from the system keychains, which the
@@ -118,7 +118,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       # Settings tells a Nix build to update with git; drop this once
       # https://github.com/herdrdev/herdr-app/issues/136 is fixed.
       substituteInPlace defaults/frame/settings/main.js \
-        --replace-fail '"A build from source: it updates with git, not here."' \
+        --replace-fail '"This build updates with git."' \
           '"Managed by nix: update it there."'
     '';
 
