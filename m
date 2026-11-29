From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.textual-fastdatatable: 0.19.3 -> 0.19.5
Date: Sun, 29 Nov 2026 12:28:51 +0000
Message-ID: <595015.patch.f0bcae188189@nixpkgs.nixlore.dev>
In-Reply-To: <595015@nixpkgs.nixlore.dev>
References: <595015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595015/commits/f0bcae188189ec6082aa1dc141fc0f59fd46589f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tconbeer/textual-fastdatatable/compare/v0.19.3...v0.19.5

Changelog: https://github.com/tconbeer/textual-fastdatatable/releases/tag/v0.19.5
---
 .../python-modules/textual-fastdatatable/default.nix        | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textual-fastdatatable/default.nix b/pkgs/development/python-modules/textual-fastdatatable/default.nix
index 2a0f095ec34d..6f3c929fa9fe 100644
--- a/pkgs/development/python-modules/textual-fastdatatable/default.nix
+++ b/pkgs/development/python-modules/textual-fastdatatable/default.nix
@@ -15,6 +15,7 @@
   polars,
 
   # tests
+  pandas,
   pytest-asyncio,
   pytest-textual-snapshot,
   pytestCheckHook,
@@ -22,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "textual-fastdatatable";
-  version = "0.19.3";
+  version = "0.19.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tconbeer";
     repo = "textual-fastdatatable";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7joocouG80vyGvGMOw09vgvzex0+38PBZA+6kDrORIY=";
+    hash = "sha256-krAvzN2XJ1PYbKH4Ds6v7Im7mmC4YHmVven/OmDyNIU=";
   };
 
   build-system = [ hatchling ];
@@ -46,6 +47,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeCheckInputs = [
+    pandas
     pytest-asyncio
     pytest-textual-snapshot
     pytestCheckHook
