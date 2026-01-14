From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] weblate: 5.15.1 -> 5.15.2
Date: Wed, 14 Jan 2026 20:12:37 +0000
Message-ID: <480144.patch.cd522a0e6c68@nixpkgs.nixlore.dev>
In-Reply-To: <480144@nixpkgs.nixlore.dev>
References: <480144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480144/commits/cd522a0e6c687eb90e7253d17fa33f97c6b805e3
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/WeblateOrg/weblate/releases/tag/weblate-5.15.2
---
 pkgs/by-name/we/weblate/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index dc6ba744b26c..91231da9b554 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -24,7 +24,7 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "weblate";
-  version = "5.15.1";
+  version = "5.15.2";
 
   pyproject = true;
 
@@ -37,7 +37,7 @@ python.pkgs.buildPythonApplication rec {
     owner = "WeblateOrg";
     repo = "weblate";
     tag = "weblate-${version}";
-    hash = "sha256-9k6H9/XW7vbXix+zadxHCNl9UJ3yE1ONa/+VRvIGk28=";
+    hash = "sha256-qNv3aaPyQ/bOrPbK7u9vtq8R1MFqXLJzvLUZfVgjMK0=";
   };
 
   build-system = with python.pkgs; [ setuptools ];
@@ -65,10 +65,7 @@ python.pkgs.buildPythonApplication rec {
     '';
 
   pythonRelaxDeps = [
-    "celery"
     "certifi"
-    "cyrtranslit"
-    "django-appconf"
     "urllib3"
   ];
 
@@ -142,6 +139,7 @@ python.pkgs.buildPythonApplication rec {
       translate-toolkit
       translation-finder
       unidecode
+      urllib3
       user-agents
       weblate-language-data
       weblate-schemas
