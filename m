From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.extract-msg: 0.58.2 -> 0.58.3
Date: Mon, 23 Nov 2026 10:40:43 +0000
Message-ID: <592064.patch.2f65d63418ed@nixpkgs.nixlore.dev>
In-Reply-To: <592064@nixpkgs.nixlore.dev>
References: <592064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592064/commits/2f65d63418edbd132cd385b8e64f95c21036c8de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TeamMsgExtractor/msg-extractor/compare/v0.58.2...v0.58.3

Changelog: https://github.com/TeamMsgExtractor/msg-extractor/blob/v0.58.3/CHANGELOG.md
---
 pkgs/development/python-modules/extract-msg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/extract-msg/default.nix b/pkgs/development/python-modules/extract-msg/default.nix
index 1d166e61d78c..96059b94e9e0 100644
--- a/pkgs/development/python-modules/extract-msg/default.nix
+++ b/pkgs/development/python-modules/extract-msg/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "extract-msg";
-  version = "0.58.2";
+  version = "0.58.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TeamMsgExtractor";
     repo = "msg-extractor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-btWCtinF5/WtnCBWxenpwMtCzmRh8AYRigIm9KMEEes=";
+    hash = "sha256-fXQ0PRk7Fndbxfl/swoNsKZH5uiJWLikdHD70M9c2u0=";
   };
 
   pythonRelaxDeps = [
