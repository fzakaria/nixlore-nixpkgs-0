From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xmltodict: 1.0.4 -> 1.0.5
Date: Wed, 02 Dec 2026 17:24:48 +0000
Message-ID: <596716.patch.323dd166aa52@nixpkgs.nixlore.dev>
In-Reply-To: <596716@nixpkgs.nixlore.dev>
References: <596716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596716/commits/323dd166aa5216802f1575260f214e5b9984beb1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/martinblech/xmltodict/compare/v1.0.4...v1.0.5

Changelog: https://github.com/martinblech/xmltodict/blob/v1.0.5/CHANGELOG.md
---
 pkgs/development/python-modules/xmltodict/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xmltodict/default.nix b/pkgs/development/python-modules/xmltodict/default.nix
index 0c928c0aa158..237141aa3904 100644
--- a/pkgs/development/python-modules/xmltodict/default.nix
+++ b/pkgs/development/python-modules/xmltodict/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "xmltodict";
-  version = "1.0.4";
+  version = "1.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "martinblech";
     repo = "xmltodict";
     tag = "v${version}";
-    hash = "sha256-G7hVtS6toUJC0YY1AXBOJSc3wnAZyWilLnT/5vvFRRw=";
+    hash = "sha256-ZUkmRjbQ7+bmJqg3yNqvTW+RJcIJ8kMTDPuT13LRSwg=";
   };
 
   build-system = [ setuptools ];
