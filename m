From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.extract-msg: 0.58.1 -> 0.58.2
Date: Sat, 07 Nov 2026 17:33:04 +0000
Message-ID: <584588.patch.4ad419cc94ab@nixpkgs.nixlore.dev>
In-Reply-To: <584588@nixpkgs.nixlore.dev>
References: <584588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584588/commits/4ad419cc94ab2d0d2b83df5702a1cebe1cbb1c1c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TeamMsgExtractor/msg-extractor/compare/v0.58.1...v0.58.2

Changelog: https://github.com/TeamMsgExtractor/msg-extractor/blob/v0.58.2/CHANGELOG.md
---
 pkgs/development/python-modules/extract-msg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/extract-msg/default.nix b/pkgs/development/python-modules/extract-msg/default.nix
index 3dca9c907993..1d166e61d78c 100644
--- a/pkgs/development/python-modules/extract-msg/default.nix
+++ b/pkgs/development/python-modules/extract-msg/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "extract-msg";
-  version = "0.58.1";
+  version = "0.58.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TeamMsgExtractor";
     repo = "msg-extractor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ctI+f8tHgHO2jr5NZBbQRoYCNkNlNmVT2kXd8NAxwEw=";
+    hash = "sha256-btWCtinF5/WtnCBWxenpwMtCzmRh8AYRigIm9KMEEes=";
   };
 
   pythonRelaxDeps = [
