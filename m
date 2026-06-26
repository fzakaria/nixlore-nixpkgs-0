From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ocamlPackages.patricia-tree: 0.11.0 -> 0.14.0
Date: Fri, 26 Jun 2026 13:05:39 +0000
Message-ID: <535648.patch.73d4e20a0a5e@nixpkgs.nixlore.dev>
In-Reply-To: <535648@nixpkgs.nixlore.dev>
References: <535648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535648/commits/73d4e20a0a5ec8935ce4fd19f0e0668fe7aaa8e8
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/patricia-tree/default.nix            | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/patricia-tree/default.nix b/pkgs/development/ocaml-modules/patricia-tree/default.nix
index a407e578bf38..5e6d051ad6fe 100644
--- a/pkgs/development/ocaml-modules/patricia-tree/default.nix
+++ b/pkgs/development/ocaml-modules/patricia-tree/default.nix
@@ -5,13 +5,15 @@
   fetchFromGitHub,
   findlib,
   mdx,
-  qcheck-core,
+  qcheck,
   ppx_inline_test,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "patricia-tree";
-  version = "0.11.0";
+  version = "0.14.0";
+
+  __structuredAttrs = true;
 
   minimalOCamlVersion = "4.14";
 
@@ -24,7 +26,7 @@ buildDunePackage (finalAttrs: {
     owner = "codex-semantics-library";
     repo = "patricia-tree";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lpmU0KhsyIHxPBiw38ssA7XFEMsRvOT03MByoJG88Xs=";
+    hash = "sha256-rWhVBmeBItRDpQSAeIuDIv9zrP6p1oIs471Bx9KUx1w=";
   };
 
   nativeCheckInputs = [
@@ -34,7 +36,7 @@ buildDunePackage (finalAttrs: {
   checkInputs = [
     mdx
     ppx_inline_test
-    qcheck-core
+    qcheck
   ];
 
   doCheck = true;
