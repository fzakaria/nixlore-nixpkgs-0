From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.llama-index-core: 0.12.46 -> 0.13.2
Date: Wed, 20 Aug 2025 11:20:23 +0000
Message-ID: <435233.patch.dd9a92b8b6b2@nixpkgs.nixlore.dev>
In-Reply-To: <435233@nixpkgs.nixlore.dev>
References: <435233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435233/commits/dd9a92b8b6b290c7cd8f9a1717bca27a259238db
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/run-llama/llama_index/compare/v0.12.46...v0.13.2

Changelog: https://github.com/run-llama/llama_index/blob/v0.13.2/CHANGELOG.md
---
 pkgs/development/python-modules/llama-index-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-core/default.nix b/pkgs/development/python-modules/llama-index-core/default.nix
index 3109f18373b7..0cc419cf1d24 100644
--- a/pkgs/development/python-modules/llama-index-core/default.nix
+++ b/pkgs/development/python-modules/llama-index-core/default.nix
@@ -39,7 +39,7 @@
 
 buildPythonPackage rec {
   pname = "llama-index-core";
-  version = "0.12.46";
+  version = "0.13.2";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -48,7 +48,7 @@ buildPythonPackage rec {
     owner = "run-llama";
     repo = "llama_index";
     tag = "v${version}";
-    hash = "sha256-B1i5zabacapc/ipPTQtQzLVZql5ifqxfFoDhaBR+eYc=";
+    hash = "sha256-UaGobSfZDIaY9NqJrv/BZX/Rc25LA1qMeznNVEr3eyk=";
   };
 
   sourceRoot = "${src.name}/${pname}";
