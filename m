From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-mongodb: 0.12.0 -> 0.12.1
Date: Wed, 14 Oct 2026 21:52:22 +0000
Message-ID: <574164.patch.6f7da774404b@nixpkgs.nixlore.dev>
In-Reply-To: <574164@nixpkgs.nixlore.dev>
References: <574164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574164/commits/6f7da774404b6d84b3aa7f191d840da8e4bafd5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-mongodb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-mongodb/default.nix b/pkgs/development/python-modules/langchain-mongodb/default.nix
index 022994f25aa9..05567fc20852 100644
--- a/pkgs/development/python-modules/langchain-mongodb/default.nix
+++ b/pkgs/development/python-modules/langchain-mongodb/default.nix
@@ -36,7 +36,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-mongodb";
-  version = "0.12.0";
+  version = "0.12.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -44,7 +44,7 @@ buildPythonPackage (finalAttrs: {
     owner = "langchain-ai";
     repo = "langchain-mongodb";
     tag = "libs/langchain-mongodb/v${finalAttrs.version}";
-    hash = "sha256-cNrVB2YKS6vP6O+gA47G3cAlxEiOrI8soL44G/BQYMM=";
+    hash = "sha256-cRp8wMKKmN9ONn5qJLYd3J+zEShubF49kADBxQCDu3g=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/langchain-mongodb";
