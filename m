From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vunnel: 0.63.1 -> 0.64.0
Date: Wed, 30 Sep 2026 10:47:17 +0000
Message-ID: <568576.patch.7c8bf3a8266c@nixpkgs.nixlore.dev>
In-Reply-To: <568576@nixpkgs.nixlore.dev>
References: <568576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568576/commits/7c8bf3a8266cec26ed35a70521dd6c615d93b741
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anchore/vunnel/compare/v0.63.1...v0.64.0

Changelog: https://github.com/anchore/vunnel/releases/tag/v0.64.0
---
 pkgs/by-name/vu/vunnel/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/vu/vunnel/package.nix b/pkgs/by-name/vu/vunnel/package.nix
index f33309884a0c..81045d0a3bcc 100644
--- a/pkgs/by-name/vu/vunnel/package.nix
+++ b/pkgs/by-name/vu/vunnel/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "vunnel";
-  version = "0.63.1";
+  version = "0.64.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anchore";
     repo = "vunnel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HdMpJRFwTK5iiIuAogoDD7V5lbdMkMx1jYmmIKNb9iE=";
+    hash = "sha256-D5AUtTXzizUIjR/nMjyb2VC26ZcsrUTwHJ5KE7SM5Cw=";
     leaveDotGit = true;
   };
 
@@ -77,10 +77,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   disabledTests = [
     # Compare output
     "test_status"
-    # TypeError
-    "test_parser"
-    # Test require network access
-    "test_rhel_provider_supports_ignore_hydra_errors"
   ];
 
   meta = {
