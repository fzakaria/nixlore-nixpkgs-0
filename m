From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python3Packages.llama-index-llms-openai: 0.6.26 -> 0.7.2
Date: Thu, 26 Mar 2026 20:55:42 +0000
Message-ID: <503851.patch.5fe134da2d71@nixpkgs.nixlore.dev>
In-Reply-To: <503851@nixpkgs.nixlore.dev>
References: <503851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503851/commits/5fe134da2d713bef574e81d4a5eb2689f37336bd
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-llms-openai/default.nix   | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-llms-openai/default.nix b/pkgs/development/python-modules/llama-index-llms-openai/default.nix
index 06ce990b16e2..3a41a6d30825 100644
--- a/pkgs/development/python-modules/llama-index-llms-openai/default.nix
+++ b/pkgs/development/python-modules/llama-index-llms-openai/default.nix
@@ -9,20 +9,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-llms-openai";
-  version = "0.6.26";
+  version = "0.7.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_llms_openai";
     inherit (finalAttrs) version;
-    hash = "sha256-NHRgLsvDDIiotYXP1XN4kdRdp4JRpeBnxNvC08w9CNs=";
+    hash = "sha256-NnpHdp9jqfZi5uP6kCT/27Q0nXbWZ+zeTAaDYNzJ3oM=";
   };
 
-  pythonRemoveDeps = [
-    # Circular dependency
-    "llama-index-agent-openai"
-  ];
-
   build-system = [ hatchling ];
 
   dependencies = [
