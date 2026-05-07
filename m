From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stringzilla: 4.6.0 -> 4.6.1
Date: Thu, 07 May 2026 01:45:51 +0000
Message-ID: <517505.patch.bb16ddb71c85@nixpkgs.nixlore.dev>
In-Reply-To: <517505@nixpkgs.nixlore.dev>
References: <517505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517505/commits/bb16ddb71c852e54a8b3e6dcaac05ccc9f5f7708
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ashvardanian/stringzilla/compare/v4.6.0...v4.6.1

Changelog: https://github.com/ashvardanian/StringZilla/releases/tag/v4.6.1
---
 pkgs/development/python-modules/stringzilla/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/stringzilla/default.nix b/pkgs/development/python-modules/stringzilla/default.nix
index 3d7c74681fea..a1caba5b81f7 100644
--- a/pkgs/development/python-modules/stringzilla/default.nix
+++ b/pkgs/development/python-modules/stringzilla/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "stringzilla";
-  version = "4.6.0";
+  version = "4.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ashvardanian";
     repo = "stringzilla";
     tag = "v${version}";
-    hash = "sha256-5WAD5ZpzhdIDv1kUVinc5z91N/tQVScO75kOPC1WWlY=";
+    hash = "sha256-yAxHOcxS4YYX0lvKwUExIBFBM5RDyFgeW9QA0WZBthA=";
   };
 
   build-system = [
@@ -34,11 +34,6 @@ buildPythonPackage rec {
 
   enabledTestPaths = [ "scripts/test_stringzilla.py" ];
 
-  disabledTests = [
-    # test downloads CaseFolding.txt from unicode.org
-    "test_utf8_case_fold_all_codepoints"
-  ];
-
   meta = {
     changelog = "https://github.com/ashvardanian/StringZilla/releases/tag/${src.tag}";
     description = "SIMD-accelerated string search, sort, hashes, fingerprints, & edit distances";
