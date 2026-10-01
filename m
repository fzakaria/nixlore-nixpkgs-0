From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.llama-index-llms-openai-like: 0.8.0 -> 0.8.1
Date: Thu, 01 Oct 2026 23:06:27 +0000
Message-ID: <569223.patch.b6af734aa403@nixpkgs.nixlore.dev>
In-Reply-To: <569223@nixpkgs.nixlore.dev>
References: <569223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569223/commits/b6af734aa403063cb1af67650a44361af47b5db9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-llms-openai-like/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-llms-openai-like/default.nix b/pkgs/development/python-modules/llama-index-llms-openai-like/default.nix
index f5af62230172..7b916b54498a 100644
--- a/pkgs/development/python-modules/llama-index-llms-openai-like/default.nix
+++ b/pkgs/development/python-modules/llama-index-llms-openai-like/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-llms-openai-like";
-  version = "0.8.0";
+  version = "0.8.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_llms_openai_like";
     inherit (finalAttrs) version;
-    hash = "sha256-RZ8RXKNDyWJSudEjmGBWGTp9CI9k9zxTNs44HgLJ1tI=";
+    hash = "sha256-G2+XO7qXy0zmxx/rVML6aDSgcewcSyZjbcYDuBjQews=";
   };
 
   build-system = [ hatchling ];
