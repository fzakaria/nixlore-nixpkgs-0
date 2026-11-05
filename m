From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tikz-editor: 1.0.0 -> 1.1.0
Date: Thu, 05 Nov 2026 00:03:43 +0000
Message-ID: <583388.patch.7792aa669d76@nixpkgs.nixlore.dev>
In-Reply-To: <583388@nixpkgs.nixlore.dev>
References: <583388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583388/commits/7792aa669d76d87cd3de78d094b4d6c6a644a476
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tikz-editor/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ti/tikz-editor/package.nix b/pkgs/by-name/ti/tikz-editor/package.nix
index e02f80ccd543..ea7a9f2d9405 100644
--- a/pkgs/by-name/ti/tikz-editor/package.nix
+++ b/pkgs/by-name/ti/tikz-editor/package.nix
@@ -17,7 +17,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tikz-editor";
-  version = "1.0.0";
+  version = "1.1.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -25,16 +25,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "DominikPeters";
     repo = "tikz-editor";
     tag = "app-v${finalAttrs.version}";
-    hash = "sha256-qr3+KZi12GWLTy89iw1i2WXC7GTfLPC2QTDSx64u6Bw=";
+    hash = "sha256-IEQp6OChJczsUgu6DZSsJMYKlAvMvkI5MAxFlZ8QPDs=";
   };
 
   cargoRoot = "apps/desktop/src-tauri";
-  cargoHash = "sha256-AHw082R5Ow2FpPujJStDQKIjxEkn8SLp3ZL9wxX7vQE=";
+  cargoHash = "sha256-oZkUvgoJ5AH2wxT5MXAK0NtH7HQsurKCCNQD80aRhAc=";
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
-    hash = "sha256-440dfBtZE6KOfDIf6SIdMCyY30OFTQG6AYN3XFjZ8rU=";
+    hash = "sha256-EtWYB2n2Na4oKgp3VcvzHQlYanLQs+LKpwa/oVyY4hY=";
   };
 
   preBuild = ''
