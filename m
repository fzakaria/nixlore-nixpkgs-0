From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tantivy: 0.26.0 -> 0.26.2
Date: Sat, 19 Sep 2026 15:40:40 +0000
Message-ID: <564969.patch.48a9ab96a719@nixpkgs.nixlore.dev>
In-Reply-To: <564969@nixpkgs.nixlore.dev>
References: <564969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564969/commits/48a9ab96a719112601b0ed2662d69b3b863073d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tantivy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tantivy/default.nix b/pkgs/development/python-modules/tantivy/default.nix
index 18fbadb40fd6..d086ad2b5098 100644
--- a/pkgs/development/python-modules/tantivy/default.nix
+++ b/pkgs/development/python-modules/tantivy/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tantivy";
-  version = "0.26.0";
+  version = "0.26.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -23,12 +23,12 @@ buildPythonPackage (finalAttrs: {
     owner = "quickwit-oss";
     repo = "tantivy-py";
     tag = finalAttrs.version;
-    hash = "sha256-VmymAxkGPFwqmsy5Y9d1/vBGUUU3xeSEteJLQIMt0FY=";
+    hash = "sha256-yxRwN4rR9RQKvXxPcg1bTOfmtt9bV4y8dMn54qKuUi8=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-RXpwDEd7RmsSySMHZJy0wH56cp+tNgimjMNSNE55Zv4=";
+    hash = "sha256-uzhP5DoAiZ9cUuxmE9l805q26XHZh70eREFqpxHEIWg=";
   };
 
   nativeBuildInputs = [
