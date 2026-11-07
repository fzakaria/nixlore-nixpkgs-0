From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastspec: 0.2.5 -> 0.2.7
Date: Sat, 07 Nov 2026 17:36:30 +0000
Message-ID: <584594.patch.96081354e353@nixpkgs.nixlore.dev>
In-Reply-To: <584594@nixpkgs.nixlore.dev>
References: <584594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584594/commits/96081354e3538a6c1f35e2d9b8e60d58aa34b15c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AnswerDotAI/fastspec/compare/0.2.5...0.2.7

Changelog: https://github.com/AnswerDotAI/fastspec/blob/refs/tags/0.2.7/CHANGELOG.md
---
 pkgs/development/python-modules/fastspec/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastspec/default.nix b/pkgs/development/python-modules/fastspec/default.nix
index 5af3ffbbbe6a..f47669f9fa23 100644
--- a/pkgs/development/python-modules/fastspec/default.nix
+++ b/pkgs/development/python-modules/fastspec/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastspec";
-  version = "0.2.5";
+  version = "0.2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastspec";
     tag = finalAttrs.version;
-    hash = "sha256-VpMIf+o5JhMm/wJ7Fysx0bicQ1hg8nHqRo35nB/aXhw=";
+    hash = "sha256-vxP9u1VMDQgFnPk3Z7Ob5HNl1eYxyl5IOVEVC9LjmB4=";
   };
 
   build-system = [ setuptools ];
