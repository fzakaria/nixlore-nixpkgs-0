From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tikz-editor: 1.1.0 -> 1.2.0
Date: Tue, 10 Nov 2026 11:05:45 +0000
Message-ID: <586045.patch.36f891381889@nixpkgs.nixlore.dev>
In-Reply-To: <586045@nixpkgs.nixlore.dev>
References: <586045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586045/commits/36f89138188927ccde7f1fb49ef1b01fa156b788
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tikz-editor/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ti/tikz-editor/package.nix b/pkgs/by-name/ti/tikz-editor/package.nix
index ea7a9f2d9405..844e3bc6bf46 100644
--- a/pkgs/by-name/ti/tikz-editor/package.nix
+++ b/pkgs/by-name/ti/tikz-editor/package.nix
@@ -17,7 +17,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tikz-editor";
-  version = "1.1.0";
+  version = "1.2.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -25,16 +25,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "DominikPeters";
     repo = "tikz-editor";
     tag = "app-v${finalAttrs.version}";
-    hash = "sha256-IEQp6OChJczsUgu6DZSsJMYKlAvMvkI5MAxFlZ8QPDs=";
+    hash = "sha256-8WJ7SPxuMmx0LL/sEOmvhCUtf2qz3utA72gj1m0B520=";
   };
 
   cargoRoot = "apps/desktop/src-tauri";
-  cargoHash = "sha256-oZkUvgoJ5AH2wxT5MXAK0NtH7HQsurKCCNQD80aRhAc=";
+  cargoHash = "sha256-runsvD87qUKjhCI7YV3oBE1Slz4AFi0DbC18h+bZH7s=";
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
-    hash = "sha256-EtWYB2n2Na4oKgp3VcvzHQlYanLQs+LKpwa/oVyY4hY=";
+    hash = "sha256-NLLbJbi0jDOzcMeV3JSNUpfI6EvD+LVYAyZtAhc9A2g=";
   };
 
   preBuild = ''
