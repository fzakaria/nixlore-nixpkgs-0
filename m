From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.crawl4ai: 0.9.0 -> 0.9.1
Date: Tue, 14 Jul 2026 08:12:23 +0000
Message-ID: <541728.patch.dc05c223eaaa@nixpkgs.nixlore.dev>
In-Reply-To: <541728@nixpkgs.nixlore.dev>
References: <541728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541728/commits/dc05c223eaaa6ee93eb5fb8783391c58a8ded665
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crawl4ai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/crawl4ai/default.nix b/pkgs/development/python-modules/crawl4ai/default.nix
index 42422ab60e3c..76367c8fbe48 100644
--- a/pkgs/development/python-modules/crawl4ai/default.nix
+++ b/pkgs/development/python-modules/crawl4ai/default.nix
@@ -52,7 +52,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "crawl4ai";
-  version = "0.9.0";
+  version = "0.9.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -61,7 +61,7 @@ buildPythonPackage (finalAttrs: {
     owner = "unclecode";
     repo = "crawl4ai";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MHCnhp7itaJ6y++uUCnObBjiJ9Jw/aFBtd35WzDBz1A=";
+    hash = "sha256-8sUsve3ha+CXElnvYjOzqoIR16KEJP5UekGMB27sGeU=";
   };
 
   pythonRelaxDeps = [
