From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] explo: 1.1.2 -> 1.1.3
Date: Tue, 28 Jul 2026 23:41:01 +0000
Message-ID: <546876.patch.7233f7595938@nixpkgs.nixlore.dev>
In-Reply-To: <546876@nixpkgs.nixlore.dev>
References: <546876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546876/commits/7233f75959385a78b8b65330caceab54788e8aa3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/explo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/explo/package.nix b/pkgs/by-name/ex/explo/package.nix
index 2c9a2864ccb8..0682ccc4fecb 100644
--- a/pkgs/by-name/ex/explo/package.nix
+++ b/pkgs/by-name/ex/explo/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "explo";
-  version = "1.1.2";
+  version = "1.1.3";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -18,7 +18,7 @@ buildGoModule (finalAttrs: {
     owner = "LumePart";
     repo = "Explo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7FIDRNZn+Yh2c/oLU3Ggb4A9y+5q3vv17eVLmGR2Zeo=";
+    hash = "sha256-Wq5oU5AVgBYN3j/m7T07ZI16RF11orysXqjPbYKVd98=";
   };
 
   webui = buildNpmPackage {
