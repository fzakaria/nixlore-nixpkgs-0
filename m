From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-google-genai: 4.2.7 -> 4.3.2
Date: Mon, 27 Jul 2026 22:40:11 +0000
Message-ID: <546466.patch.fd1addcbcbbe@nixpkgs.nixlore.dev>
In-Reply-To: <546466@nixpkgs.nixlore.dev>
References: <546466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546466/commits/fd1addcbcbbe4789e09ee0a65cb2e24edc0e54ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-google-genai/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-google-genai/default.nix b/pkgs/development/python-modules/langchain-google-genai/default.nix
index f613cccc2e3d..e72567cebdaa 100644
--- a/pkgs/development/python-modules/langchain-google-genai/default.nix
+++ b/pkgs/development/python-modules/langchain-google-genai/default.nix
@@ -29,7 +29,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-google-genai";
-  version = "4.2.7";
+  version = "4.3.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
     owner = "langchain-ai";
     repo = "langchain-google";
     tag = "libs/genai/v${finalAttrs.version}";
-    hash = "sha256-pfjnXbUr8lkztcNZ8JImi+NiMF0DHOS3qtFsv5fKDiU=";
+    hash = "sha256-6RI1LNbjwqr+ZUkPPhbscCTBw+szY9SOiyxsAOeviwI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/genai";
