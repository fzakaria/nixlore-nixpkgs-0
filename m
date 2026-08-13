From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fromager: 0.91.0 -> 0.94.0
Date: Thu, 13 Aug 2026 00:16:20 +0000
Message-ID: <552072.patch.9f61d8b14220@nixpkgs.nixlore.dev>
In-Reply-To: <552072@nixpkgs.nixlore.dev>
References: <552072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552072/commits/9f61d8b1422067af82d5412e6918cc1b8e3e12e2
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/python-wheel-build/fromager/releases/tag/0.92.0
https://github.com/python-wheel-build/fromager/releases/tag/0.93.0
https://github.com/python-wheel-build/fromager/releases/tag/0.94.0
---
 pkgs/by-name/fr/fromager/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fr/fromager/package.nix b/pkgs/by-name/fr/fromager/package.nix
index 34912d3be0d5..cf0f7a4a0906 100644
--- a/pkgs/by-name/fr/fromager/package.nix
+++ b/pkgs/by-name/fr/fromager/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fromager";
-  version = "0.91.0";
+  version = "0.94.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-wheel-build";
     repo = "fromager";
     tag = finalAttrs.version;
-    hash = "sha256-N+4DbKNUpQdkJAfr0vwlfXJS8FLLBOXxuzkLoJblJM4=";
+    hash = "sha256-h+WQlz1JIwlAF2wXVaUWScEE87P/r5bBFcDVMLalsEM=";
   };
 
   build-system = with python3Packages; [
@@ -59,11 +59,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "fromager"
   ];
 
-  # Upstream runs pytest with `--log-level DEBUG`, which this test suite
-  # relies on for caplog assertions against INFO records.
-  # Reported: https://github.com/python-wheel-build/fromager/issues/1274
-  pytestFlags = [ "--log-level=DEBUG" ];
-
   meta = {
     description = "Wheel maker";
     homepage = "https://pypi.org/project/fromager/";
