From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python313Packages.commoncode: 32.4.0 -> 32.4.2
Date: Mon, 26 Jan 2026 11:58:20 +0000
Message-ID: <483963.patch.1135bbb6758c@nixpkgs.nixlore.dev>
In-Reply-To: <483963@nixpkgs.nixlore.dev>
References: <483963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483963/commits/1135bbb6758ccdc7a0ca0efbe24c0ba04a8e9140
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nexB/commoncode/compare/v32.4.0...v32.4.2

Changelog: https://github.com/nexB/commoncode/blob/v32.4.2/CHANGELOG.rst
---
 pkgs/development/python-modules/commoncode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/commoncode/default.nix b/pkgs/development/python-modules/commoncode/default.nix
index 87bf7d225fa7..2a4d0af5dd09 100644
--- a/pkgs/development/python-modules/commoncode/default.nix
+++ b/pkgs/development/python-modules/commoncode/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "commoncode";
-  version = "32.4.0";
+  version = "32.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nexB";
     repo = "commoncode";
     tag = "v${version}";
-    hash = "sha256-k9E/Yz6G3IHJPf3BlscZNSL4Qk9WyGU3vXA+U+GwWA0=";
+    hash = "sha256-A2FE+qhLQahuAtptP3hCnIUgh7j61Wf02avO6DM0b5E=";
   };
 
   dontConfigure = true;
