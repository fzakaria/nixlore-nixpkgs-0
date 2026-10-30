From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spacy: 3.8.16 -> 3.8.19
Date: Fri, 30 Oct 2026 05:49:02 +0000
Message-ID: <580811.patch.ddefc0b3e6c9@nixpkgs.nixlore.dev>
In-Reply-To: <580811@nixpkgs.nixlore.dev>
References: <580811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580811/commits/ddefc0b3e6c9e1f66d05d135e3e7d6e38a61664d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/explosion/spaCy/compare/release-v3.8.16...release-v3.8.19

Changelog: https://github.com/explosion/spaCy/releases/tag/release-v3.8.19
---
 pkgs/development/python-modules/spacy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
index bebf00700a8d..4932ced7f885 100644
--- a/pkgs/development/python-modules/spacy/default.nix
+++ b/pkgs/development/python-modules/spacy/default.nix
@@ -49,7 +49,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "spacy";
-  version = "3.8.16";
+  version = "3.8.19";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -57,7 +57,7 @@ buildPythonPackage (finalAttrs: {
     owner = "explosion";
     repo = "spaCy";
     tag = "release-v${finalAttrs.version}";
-    hash = "sha256-EFzzb9hMBjFh3hD+xId7uxkTVsg92WNiUaCKBRa0bnw=";
+    hash = "sha256-NpW6QrtmG/2X6AVWBw0W+P38ZcXOfESYAdy8N6VMirc=";
   };
 
   build-system = [
