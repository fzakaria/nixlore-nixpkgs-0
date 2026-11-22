From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.publicsuffixlist: 1.1.2.20261120 -> 1.1.2.20261122
Date: Sun, 22 Nov 2026 13:50:26 +0000
Message-ID: <591738.patch.7a9ef1aa2bdb@nixpkgs.nixlore.dev>
In-Reply-To: <591738@nixpkgs.nixlore.dev>
References: <591738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591738/commits/7a9ef1aa2bdb16d4dd6259ac41a9ab2bbd9c20f1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.1.2.20261122-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index 5a7582b102bb..ebf1f6d85371 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.2.20261120";
+  version = "1.1.2.20261122";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-bslD/cI3lGfrPIa53MwNbfqDk9vg83t9P6R2dYMRJNQ=";
+    hash = "sha256-74L3I3v676Zt/l38pE5BTngfB1ORY2hXfdsBZnehQUE=";
   };
 
   postPatch = ''
