From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.langsmith: 0.4.59 -> 0.5.1
Date: Sat, 27 Dec 2025 19:42:34 +0000
Message-ID: <474623.patch.c46a39c7be8d@nixpkgs.nixlore.dev>
In-Reply-To: <474623@nixpkgs.nixlore.dev>
References: <474623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474623/commits/c46a39c7be8d45091e1d982208685f694726b60e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DIFF: https://github.com/langchain-ai/langsmith-sdk/compare/v0.4.59...v0.5.1
CHANGELOG: https://github.com/langchain-ai/langsmith-sdk/releases/tag/v0.5.1
---
 pkgs/development/python-modules/langsmith/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langsmith/default.nix b/pkgs/development/python-modules/langsmith/default.nix
index d8aa90d054d9..2d336e2bdbbc 100644
--- a/pkgs/development/python-modules/langsmith/default.nix
+++ b/pkgs/development/python-modules/langsmith/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage rec {
   pname = "langsmith";
-  version = "0.4.59";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langsmith-sdk";
     tag = "v${version}";
-    hash = "sha256-IL1lwV+WkIpYAlx+n08XlzbvzyDMUQCCZKmA+ImBIqU=";
+    hash = "sha256-6iJk8JfGIhrAcEXrsJKWn0G2jJ2kitWjx/YJCWcGNfY=";
   };
 
   sourceRoot = "${src.name}/python";
