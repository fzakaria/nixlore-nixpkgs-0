From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastgit: 0.1.5 -> 0.1.6
Date: Mon, 30 Nov 2026 08:47:48 +0000
Message-ID: <595463.patch.49afc75c6a3f@nixpkgs.nixlore.dev>
In-Reply-To: <595463@nixpkgs.nixlore.dev>
References: <595463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595463/commits/49afc75c6a3f22197e2c43e893cba0f8fc920b08
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AnswerDotAI/fastgit/compare/0.1.5...0.1.6

Changelog: https://github.com/AnswerDotAI/fastgit/blob/0.1.6/CHANGELOG.md
---
 pkgs/development/python-modules/fastgit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastgit/default.nix b/pkgs/development/python-modules/fastgit/default.nix
index e9af77c0bcc7..f8566825cf7e 100644
--- a/pkgs/development/python-modules/fastgit/default.nix
+++ b/pkgs/development/python-modules/fastgit/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastgit";
-  version = "0.1.5";
+  version = "0.1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastgit";
     tag = finalAttrs.version;
-    hash = "sha256-sCg7Ry82NyPPSpgbGAw5z7c/b9o5xjOe6uzUN4rLG8Y=";
+    hash = "sha256-OwCCZ553YF7ENg7OM5okCstvkgff0eUnwzA8WtkPiao=";
   };
 
   build-system = [ setuptools ];
