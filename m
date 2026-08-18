From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python3Packages.instructor: 1.15.1 -> 1.15.4
Date: Tue, 18 Aug 2026 19:12:06 +0000
Message-ID: <554025.patch.f24775ff0523@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/f24775ff0523258a88b1490388bc4472bb1b1c6d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jxnl/instructor/releases/tag/v1.15.4
---
 pkgs/development/python-modules/instructor/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/instructor/default.nix b/pkgs/development/python-modules/instructor/default.nix
index fc56722b9f16..6d7dd15fec70 100644
--- a/pkgs/development/python-modules/instructor/default.nix
+++ b/pkgs/development/python-modules/instructor/default.nix
@@ -33,14 +33,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "instructor";
-  version = "1.15.1";
+  version = "1.15.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jxnl";
     repo = "instructor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+mYVg4IuoU/GEK/L3qXUfO224eWMrRtoXTTi8RhOJk4=";
+    hash = "sha256-nBVjmd+Y/woAOtLU4pUQiKrVAtpSBng0PpDc8TLk8fE=";
   };
 
   build-system = [ hatchling ];
@@ -112,7 +112,7 @@ buildPythonPackage (finalAttrs: {
     # Tests require OpenAI API key
     "tests/llm/"
     # Network and requires API keys
-    "tests/test_auto_client.py"
+    "tests/providers/test_auto_client.py"
     # annoying dependencies
     "tests/docs"
     "examples"
