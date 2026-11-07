From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastgit: 0.1.4 -> 0.1.5
Date: Sat, 07 Nov 2026 17:36:42 +0000
Message-ID: <584595.patch.0032954bd490@nixpkgs.nixlore.dev>
In-Reply-To: <584595@nixpkgs.nixlore.dev>
References: <584595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584595/commits/0032954bd4901fcc92d2c0f0cccce87107b7434d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AnswerDotAI/fastgit/compare/0.1.4...0.1.5

Changelog: https://github.com/AnswerDotAI/fastgit/blob/0.1.5/CHANGELOG.md
---
 pkgs/development/python-modules/fastgit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastgit/default.nix b/pkgs/development/python-modules/fastgit/default.nix
index a9b86fc6f27a..e9af77c0bcc7 100644
--- a/pkgs/development/python-modules/fastgit/default.nix
+++ b/pkgs/development/python-modules/fastgit/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastgit";
-  version = "0.1.4";
+  version = "0.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastgit";
     tag = finalAttrs.version;
-    hash = "sha256-sBnl4CWYts4cjQ/etfPN1IZWlT1TPDGW+aM/oPukR0E=";
+    hash = "sha256-sCg7Ry82NyPPSpgbGAw5z7c/b9o5xjOe6uzUN4rLG8Y=";
   };
 
   build-system = [ setuptools ];
