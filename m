From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.cyclopts: 4.2.2 -> 4.2.3
Date: Fri, 14 Nov 2025 18:20:04 +0000
Message-ID: <461663.patch.38784943ea97@nixpkgs.nixlore.dev>
In-Reply-To: <461663@nixpkgs.nixlore.dev>
References: <461663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461663/commits/38784943ea97de6e6f470787a7332857ea28f6ff
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BrianPugh/cyclopts/compare/v4.2.2...v4.2.3

Changelog: https://github.com/BrianPugh/cyclopts/releases/tag/v4.2.3
---
 pkgs/development/python-modules/cyclopts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
index 9f1c41fa9921..69f39237ea7f 100644
--- a/pkgs/development/python-modules/cyclopts/default.nix
+++ b/pkgs/development/python-modules/cyclopts/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "cyclopts";
-  version = "4.2.2";
+  version = "4.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BrianPugh";
     repo = "cyclopts";
     tag = "v${version}";
-    hash = "sha256-JIWdI9NwZVQzMV7BxJyvuIORo7u4eyM1JcvR8A/Q8x8=";
+    hash = "sha256-NNhbR1Fl7WIVrlJOLbMbNcUOi1/1XaOa0N6SGbeOOlE=";
   };
 
   build-system = [
