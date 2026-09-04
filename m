From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.patricia-tree: 0.14.0 -> 0.15.0
Date: Fri, 04 Sep 2026 09:58:05 +0000
Message-ID: <559845.patch.64c3aa81257b@nixpkgs.nixlore.dev>
In-Reply-To: <559845@nixpkgs.nixlore.dev>
References: <559845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559845/commits/64c3aa81257b4376f36a95a10534c0b03e7f50c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/patricia-tree/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/patricia-tree/default.nix b/pkgs/development/ocaml-modules/patricia-tree/default.nix
index 5e6d051ad6fe..d9253377e3db 100644
--- a/pkgs/development/ocaml-modules/patricia-tree/default.nix
+++ b/pkgs/development/ocaml-modules/patricia-tree/default.nix
@@ -11,7 +11,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "patricia-tree";
-  version = "0.14.0";
+  version = "0.15.0";
 
   __structuredAttrs = true;
 
@@ -26,7 +26,7 @@ buildDunePackage (finalAttrs: {
     owner = "codex-semantics-library";
     repo = "patricia-tree";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rWhVBmeBItRDpQSAeIuDIv9zrP6p1oIs471Bx9KUx1w=";
+    hash = "sha256-u2t63vGV4tNF0RzbdkvQrpmwe7ep03TPtZehbPxasWI=";
   };
 
   nativeCheckInputs = [
