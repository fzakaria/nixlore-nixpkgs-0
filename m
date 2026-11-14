From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] strictdoc: 0.27.1 -> 0.30.4
Date: Sat, 14 Nov 2026 03:19:54 +0000
Message-ID: <587944.patch.3eea2916ac04@nixpkgs.nixlore.dev>
In-Reply-To: <587944@nixpkgs.nixlore.dev>
References: <587944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587944/commits/3eea2916ac047c7116e2e4c1d11a78ab5a42223c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/strictdoc-project/strictdoc/compare/0.27.1...0.30.4

Changelog: https://github.com/strictdoc-project/strictdoc/releases/tag/0.30.4
---
 pkgs/by-name/st/strictdoc/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/strictdoc/package.nix b/pkgs/by-name/st/strictdoc/package.nix
index 2efe8fe46677..8ce15ea26c16 100644
--- a/pkgs/by-name/st/strictdoc/package.nix
+++ b/pkgs/by-name/st/strictdoc/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "strictdoc";
-  version = "0.27.1";
+  version = "0.30.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strictdoc-project";
     repo = "strictdoc";
     tag = finalAttrs.version;
-    hash = "sha256-z9e/ZkKeiuNgkn0FoAYX2fxo60TH5hqsLRzpaVvS2u4=";
+    hash = "sha256-5YG59SvgCPT7V2VX/QyLuai+bNcs1VbfJcUxg/W5+nE=";
   };
 
   build-system = [
@@ -72,6 +72,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   };
 
   pythonRelaxDeps = [
+    "pypdf"
     "python-datauri"
     "xlsxwriter"
   ];
