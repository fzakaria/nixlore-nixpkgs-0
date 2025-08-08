From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.safetensors: 0.6.1 -> 0.6.2
Date: Fri, 08 Aug 2025 14:14:12 +0000
Message-ID: <432019.patch.6238ed3a0f8e@nixpkgs.nixlore.dev>
In-Reply-To: <432019@nixpkgs.nixlore.dev>
References: <432019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432019/commits/6238ed3a0f8e3fcca4d3b8ba52afaae14c99cfa9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/safetensors/compare/v0.6.1...v0.6.2

Changelog: https://github.com/huggingface/safetensors/releases/tag/v0.6.2
---
 pkgs/development/python-modules/safetensors/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/safetensors/default.nix b/pkgs/development/python-modules/safetensors/default.nix
index e2f08adcee98..b0a20ac9e064 100644
--- a/pkgs/development/python-modules/safetensors/default.nix
+++ b/pkgs/development/python-modules/safetensors/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "safetensors";
-  version = "0.6.1";
+  version = "0.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "safetensors";
     tag = "v${version}";
-    hash = "sha256-GHeulf1LNl6vxu0mQLdU4FhMWMLxo34HmTdIMtHz+so=";
+    hash = "sha256-IyKk29jMAbYW+16mrpqQWjnsmNFEvUwkB048AAx/Cvw=";
   };
 
   sourceRoot = "${src.name}/bindings/python";
@@ -45,7 +45,7 @@ buildPythonPackage rec {
       src
       sourceRoot
       ;
-    hash = "sha256-2s5cdhR2KO6qBw9ZJmo/zW8+dIBN3kccUpOMfm8vKmA=";
+    hash = "sha256-+92fCILZwk/TknGXgR9lRN55WnmkgUJfCszFthstzXs=";
   };
 
   nativeBuildInputs = [
