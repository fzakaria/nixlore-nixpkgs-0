From: "sarahec" <sarahec@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python312Packages.langchain: 1.0.2 -> 1.0.8
Date: Sun, 23 Nov 2025 20:11:06 +0000
Message-ID: <464365.patch.026be8bb058c@nixpkgs.nixlore.dev>
In-Reply-To: <464365@nixpkgs.nixlore.dev>
References: <464365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464365/commits/026be8bb058c7feb1bc729a0011ea7387a7407b6
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index 47e9dbbf61d7..6dd4cfd69335 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -45,14 +45,14 @@
 
 buildPythonPackage rec {
   pname = "langchain";
-  version = "1.0.2";
+  version = "1.0.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain==${version}";
-    hash = "sha256-NQra/L7OfnVyFTbGkSDcG30r8W733eAs9abII53wy4g=";
+    hash = "sha256-fvg5L9AtGEk9lkl7ruuRXFNvB10peah11Gy5v1e0xYE=";
   };
 
   sourceRoot = "${src.name}/libs/langchain_v1";
