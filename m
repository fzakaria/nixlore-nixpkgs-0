From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] python3Packages.translation-finder: 3.4.0 -> 3.10.0
Date: Wed, 18 Nov 2026 14:43:34 +0000
Message-ID: <589941.patch.0fd1145c66ec@nixpkgs.nixlore.dev>
In-Reply-To: <589941@nixpkgs.nixlore.dev>
References: <589941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589941/commits/0fd1145c66ec8f122d1d3a74e08fef70e9c69a3a
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/WeblateOrg/translation-finder/compare/3.4.0...3.10.0

Changelog: https://github.com/WeblateOrg/translation-finder/blob/3.10.0/CHANGES.rst
---
 .../python-modules/translation-finder/default.nix           | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/translation-finder/default.nix b/pkgs/development/python-modules/translation-finder/default.nix
index 2a54a3202e7b..52f65239b7b0 100644
--- a/pkgs/development/python-modules/translation-finder/default.nix
+++ b/pkgs/development/python-modules/translation-finder/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   setuptools,
   charset-normalizer,
-  ruamel-yaml,
   weblate-language-data,
   pytestCheckHook,
   hypothesis,
@@ -12,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "translation-finder";
-  version = "3.4.0";
+  version = "3.10.0";
 
   pyproject = true;
 
@@ -22,14 +21,13 @@ buildPythonPackage (finalAttrs: {
     owner = "WeblateOrg";
     repo = "translation-finder";
     tag = finalAttrs.version;
-    hash = "sha256-uPX3jKQoQxvtu01TwSmmFOjxMtiZsAwBja9jilaa5+o=";
+    hash = "sha256-5KTR6+9ZpjDRtKnRuzFMOyX4ItInY7+Pg3Gnx3yyr5c=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     charset-normalizer
-    ruamel-yaml
     weblate-language-data
   ];
 
