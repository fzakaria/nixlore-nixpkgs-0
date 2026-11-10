From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.publicsuffixlist: 1.1.2.20261105 -> 1.1.2.20261109
Date: Tue, 10 Nov 2026 07:25:02 +0000
Message-ID: <585963.patch.dfa0b565f7c3@nixpkgs.nixlore.dev>
In-Reply-To: <585963@nixpkgs.nixlore.dev>
References: <585963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585963/commits/dfa0b565f7c388b10a4c832f8328e2f623e2a1de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.1.2.20261109-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index 0731a96b1865..1ca995eb23a4 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.2.20261105";
+  version = "1.1.2.20261109";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-n0J4Y1bDZlzso8eBMnBReMZw2X9m1lhkrtXCamdTma0=";
+    hash = "sha256-ctoWGiOB6ZGniavqSUeyAUgGsFop0lOd4/3B+dXdoVI=";
   };
 
   postPatch = ''
