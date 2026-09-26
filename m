From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain: 1.4.0 -> 1.4.2
Date: Sat, 26 Sep 2026 04:58:11 +0000
Message-ID: <567057.patch.4e4f309e67a4@nixpkgs.nixlore.dev>
In-Reply-To: <567057@nixpkgs.nixlore.dev>
References: <567057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567057/commits/4e4f309e67a432074248464223691808e0d8be0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index 0fe400edda28..0764a00f5465 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -46,7 +46,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain";
-  version = "1.4.0";
+  version = "1.4.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -54,7 +54,7 @@ buildPythonPackage (finalAttrs: {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain==${finalAttrs.version}";
-    hash = "sha256-p4YqDRa37QC0diLMUPUX1J8Rc3q+DFxjPU+w8M0EJtY=";
+    hash = "sha256-sIZYm7DfJy6FnahhWFMQy9kT5r9hjpdbeEwRxJYAR+Q=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/langchain_v1";
