From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] python3Packages.transformers: 5.17.0 -> 5.22.1
Date: Thu, 01 Oct 2026 08:54:46 +0000
Message-ID: <568954.patch.7953f97feabe@nixpkgs.nixlore.dev>
In-Reply-To: <568954@nixpkgs.nixlore.dev>
References: <568954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568954/commits/7953f97feabe537696279fcaa94973dce02c1b46
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/transformers/compare/v5.17.0...v5.22.1

Changelog: https://github.com/huggingface/transformers/releases/tag/v5.22.1

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/transformers/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
index 4f15bb875171..1a8148b16cb2 100644
--- a/pkgs/development/python-modules/transformers/default.nix
+++ b/pkgs/development/python-modules/transformers/default.nix
@@ -84,7 +84,6 @@
   gitpython,
   urllib3,
   libcst,
-  tomli,
   # opentelemetry
   opentelemetry-api,
   opentelemetry-exporter-otlp,
@@ -93,7 +92,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "transformers";
-  version = "5.17.0";
+  version = "5.22.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -101,7 +100,7 @@ buildPythonPackage (finalAttrs: {
     owner = "huggingface";
     repo = "transformers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zPVsX4i4Qe7yMW3gmTysPsIvXZ4cQWU0gITA/1vSlEw=";
+    hash = "sha256-mAo8RhoEWOkCI7XD5LDdN8fiptAN2ljWwd1RR6MGLyo=";
   };
 
   build-system = [ setuptools ];
@@ -191,7 +190,6 @@ buildPythonPackage (finalAttrs: {
       urllib3
       libcst
       rich
-      tomli
     ];
     docs = [
       # hf-docs-builder
