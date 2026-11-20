From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.publicsuffixlist: 1.1.2.20261115 -> 1.1.2.20261120
Date: Fri, 20 Nov 2026 19:31:11 +0000
Message-ID: <590972.patch.ca0a7ec07123@nixpkgs.nixlore.dev>
In-Reply-To: <590972@nixpkgs.nixlore.dev>
References: <590972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590972/commits/ca0a7ec07123c4ddc3a274d0df8f48b7520da470
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.1.2.20261120-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index 9226f025ef4f..5a7582b102bb 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.2.20261115";
+  version = "1.1.2.20261120";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-/61cSYz+MxGBqwUbmUl45jlBjn2b0kM2udL0y6hFU0M=";
+    hash = "sha256-bslD/cI3lGfrPIa53MwNbfqDk9vg83t9P6R2dYMRJNQ=";
   };
 
   postPatch = ''
