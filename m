From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-ollama: 1.1.0 -> 1.2.0
Date: Wed, 02 Dec 2026 08:18:16 +0000
Message-ID: <596479.patch.bb61ef366258@nixpkgs.nixlore.dev>
In-Reply-To: <596479@nixpkgs.nixlore.dev>
References: <596479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596479/commits/bb61ef36625859de8acfbaa8563c084e4532cdd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-ollama/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-ollama/default.nix b/pkgs/development/python-modules/langchain-ollama/default.nix
index 376d34717788..73b129024c8c 100644
--- a/pkgs/development/python-modules/langchain-ollama/default.nix
+++ b/pkgs/development/python-modules/langchain-ollama/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-ollama";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-ollama==${finalAttrs.version}";
-    hash = "sha256-4MbrfHf/ElBFR9cXIx+spQB+xsw2aj94IBJ5hcB6SJ0=";
+    hash = "sha256-pm8diNz+wwAuRSbjBMCTHjpZjtbhK/PzjW7RI1iNoJU=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/partners/ollama";
