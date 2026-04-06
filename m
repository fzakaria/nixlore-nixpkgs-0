From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.cwl-upgrader: 1.2.14 -> 1.2.15
Date: Mon, 06 Apr 2026 16:57:52 +0000
Message-ID: <507318.patch.a011771bb4fa@nixpkgs.nixlore.dev>
In-Reply-To: <507318@nixpkgs.nixlore.dev>
References: <507318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507318/commits/a011771bb4fa755a18083839266d0baa4d8499ad
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/common-workflow-language/cwl-upgrader/compare/v1.2.14...v1.2.15

Changelog: https://github.com/common-workflow-language/cwl-upgrader/releases/tag/v1.2.15
---
 pkgs/development/python-modules/cwl-upgrader/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cwl-upgrader/default.nix b/pkgs/development/python-modules/cwl-upgrader/default.nix
index 6dccb78314b6..e0dbc1e4df7e 100644
--- a/pkgs/development/python-modules/cwl-upgrader/default.nix
+++ b/pkgs/development/python-modules/cwl-upgrader/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "cwl-upgrader";
-  version = "1.2.14";
+  version = "1.2.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "common-workflow-language";
     repo = "cwl-upgrader";
     tag = "v${version}";
-    hash = "sha256-bkICax7HIEo8ypttXgDmCl82JfVkV2T11fLRK1/0hz8=";
+    hash = "sha256-7gmwz3a3IYky/Eof4fnSp3P5oSAko91drcX7i9CwZUY=";
   };
 
   postPatch = ''
