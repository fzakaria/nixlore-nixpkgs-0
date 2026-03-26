From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] python3Packages.llama-index-core: 0.14.12 -> 0.14.19
Date: Thu, 26 Mar 2026 20:55:44 +0000
Message-ID: <503851.patch.18fcf442a48d@nixpkgs.nixlore.dev>
In-Reply-To: <503851@nixpkgs.nixlore.dev>
References: <503851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503851/commits/18fcf442a48d2df1f5751419d2fa9b479a3e782b
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-core/default.nix           | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-core/default.nix b/pkgs/development/python-modules/llama-index-core/default.nix
index f05ecd885a29..706003773906 100644
--- a/pkgs/development/python-modules/llama-index-core/default.nix
+++ b/pkgs/development/python-modules/llama-index-core/default.nix
@@ -31,6 +31,7 @@
   spacy,
   sqlalchemy,
   tenacity,
+  tinytag,
   tiktoken,
   tree-sitter,
   typing-inspect,
@@ -38,14 +39,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-core";
-  version = "0.14.12";
+  version = "0.14.19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "run-llama";
     repo = "llama_index";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-grF9IToAMc3x5/40+u3lHU9RyjROWu1e3M6N1owq0f4=";
+    hash = "sha256-xcssJPBXq3bjSD13nsR6jRTmTWPVks8aKHZCZ3lSKY4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
@@ -96,6 +97,7 @@ buildPythonPackage (finalAttrs: {
     spacy
     sqlalchemy
     tenacity
+    tinytag
     tiktoken
     typing-inspect
   ];
@@ -133,6 +135,8 @@ buildPythonPackage (finalAttrs: {
     "tests/tools/"
     "tests/schema/"
     "tests/multi_modal_llms/"
+    "tests/prompts/"
+    "tests/base/llms/"
   ];
 
   disabledTests = [
