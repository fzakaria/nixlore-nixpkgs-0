From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tantivy: 0.26.2 -> 0.27.0
Date: Tue, 03 Nov 2026 07:08:13 +0000
Message-ID: <582565.patch.b0877871275f@nixpkgs.nixlore.dev>
In-Reply-To: <582565@nixpkgs.nixlore.dev>
References: <582565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582565/commits/b0877871275fb6eebf54f2e3345ad9cf476cab05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tantivy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tantivy/default.nix b/pkgs/development/python-modules/tantivy/default.nix
index d086ad2b5098..acb58262466c 100644
--- a/pkgs/development/python-modules/tantivy/default.nix
+++ b/pkgs/development/python-modules/tantivy/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tantivy";
-  version = "0.26.2";
+  version = "0.27.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -23,12 +23,12 @@ buildPythonPackage (finalAttrs: {
     owner = "quickwit-oss";
     repo = "tantivy-py";
     tag = finalAttrs.version;
-    hash = "sha256-yxRwN4rR9RQKvXxPcg1bTOfmtt9bV4y8dMn54qKuUi8=";
+    hash = "sha256-S3wB5etg9ZPSCXLqEeMCjWHvXr8IhVFZMiBXebG4cV0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-uzhP5DoAiZ9cUuxmE9l805q26XHZh70eREFqpxHEIWg=";
+    hash = "sha256-ICz3hRuE5gNv73ea8iWK+5TDavgI4r6Pv2NGugPFork=";
   };
 
   nativeBuildInputs = [
