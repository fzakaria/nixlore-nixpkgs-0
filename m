From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyclopts: 4.25.0 -> 4.25.2
Date: Sun, 13 Sep 2026 06:46:59 +0000
Message-ID: <562792.patch.5e9ecfde50c8@nixpkgs.nixlore.dev>
In-Reply-To: <562792@nixpkgs.nixlore.dev>
References: <562792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562792/commits/5e9ecfde50c85660e012f3b8c2cb013ca9af0be3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BrianPugh/cyclopts/compare/v4.25.0...v4.25.2

Changelog: https://github.com/BrianPugh/cyclopts/releases/tag/v4.25.2
---
 pkgs/development/python-modules/cyclopts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
index 37c8482457a3..41358f45d733 100644
--- a/pkgs/development/python-modules/cyclopts/default.nix
+++ b/pkgs/development/python-modules/cyclopts/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyclopts";
-  version = "4.25.0";
+  version = "4.25.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BrianPugh";
     repo = "cyclopts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SdI2xoPyLf3g+9zhGVyZIzGFwbezMku5l3h7SqeR79k=";
+    hash = "sha256-vDp2yihITycUt+orfZhTeM1iolDjqazBjn03e0txQdE=";
   };
 
   pythonRelaxDeps = [ "rich-rst" ];
