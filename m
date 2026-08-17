From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.flax: 0.12.8 -> 0.12.9
Date: Mon, 17 Aug 2026 21:13:55 +0000
Message-ID: <553714.patch.47ca21b22dba@nixpkgs.nixlore.dev>
In-Reply-To: <553714@nixpkgs.nixlore.dev>
References: <553714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553714/commits/47ca21b22dbadd6c7c79f9bd64c2eb16839e3cd5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/flax/compare/v0.12.8...v0.12.9

Changelog: https://github.com/google/flax/releases/tag/v0.12.9
---
 pkgs/development/python-modules/flax/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
index 51fdcbf27b9e..4b64893b7674 100644
--- a/pkgs/development/python-modules/flax/default.nix
+++ b/pkgs/development/python-modules/flax/default.nix
@@ -16,6 +16,7 @@
   pyyaml,
   rich,
   tensorstore,
+  treescope,
   typing-extensions,
 
   # tests
@@ -27,7 +28,7 @@
   pytest-xdist,
   sphinx,
   tensorflow,
-  treescope,
+  torch,
 
   writeScript,
   tomlq,
@@ -35,7 +36,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "flax";
-  version = "0.12.8";
+  version = "0.12.9";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -43,7 +44,7 @@ buildPythonPackage (finalAttrs: {
     owner = "google";
     repo = "flax";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0I5RwA1ORlWtSawOZhgsZMBQSOusyxD0WnIoPgZdxZw=";
+    hash = "sha256-Zh5PE9pq+loJCIW5EPvtWTco/ouIK3TzJ0o3Ydthz00=";
   };
 
   build-system = [
@@ -75,6 +76,7 @@ buildPythonPackage (finalAttrs: {
     pytest-xdist
     sphinx
     tensorflow
+    torch
   ];
 
   disabledTestPaths = [
