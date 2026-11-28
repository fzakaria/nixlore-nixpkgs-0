From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastcore: 2.2.49 -> 2.3.3
Date: Sat, 28 Nov 2026 09:00:44 +0000
Message-ID: <594507.patch.d6193f6d3350@nixpkgs.nixlore.dev>
In-Reply-To: <594507@nixpkgs.nixlore.dev>
References: <594507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594507/commits/d6193f6d3350d03ce622848cf12304c36840fd10
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AnswerDotAI/fastcore/compare/2.2.49...2.3.3

Changelog: https://github.com/AnswerDotAI/fastcore/blob/2.3.3/CHANGELOG.md
---
 pkgs/development/python-modules/fastcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index b9ce71dd6bbb..98ca45cd4b98 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastcore";
-  version = "2.2.49";
+  version = "2.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastcore";
     tag = finalAttrs.version;
-    hash = "sha256-jWWeHUTg3lriWZ1db1zsRyf4RKG6dZ0db1FOaLkfa9k=";
+    hash = "sha256-JBMtf3NHtQ8AEL0JViq2/ytvaVbuWLPG3KvwqPUDgt4=";
   };
 
   build-system = [ setuptools ];
