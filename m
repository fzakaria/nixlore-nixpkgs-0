From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pylance: 10.0.0 -> 11.0.0
Date: Sat, 22 Aug 2026 02:05:09 +0000
Message-ID: <555274.patch.4e1f58216ec9@nixpkgs.nixlore.dev>
In-Reply-To: <555274@nixpkgs.nixlore.dev>
References: <555274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555274/commits/4e1f58216ec9ae52312bf36ca17ff51a4e95d023
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lancedb/lance/compare/v10.0.0...v11.0.0

Changelog: https://github.com/lancedb/lance/releases/tag/v11.0.0
---
 pkgs/development/python-modules/pylance/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pylance/default.nix b/pkgs/development/python-modules/pylance/default.nix
index e5bd8b4892e3..144110325c70 100644
--- a/pkgs/development/python-modules/pylance/default.nix
+++ b/pkgs/development/python-modules/pylance/default.nix
@@ -29,13 +29,14 @@
   pillow,
   polars,
   psutil,
+  pytest-xdist,
   pytestCheckHook,
   tqdm,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pylance";
-  version = "10.0.0";
+  version = "11.0.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -43,7 +44,7 @@ buildPythonPackage (finalAttrs: {
     owner = "lancedb";
     repo = "lance";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-s97gITRZ7NLYQyBPd3vbn7mNB8By0CKbg4uEIL7gLkc=";
+    hash = "sha256-+EHbyo+YLqp6TyUBWEbKRy44NUrRZjalRzjtVnaBDOk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python";
@@ -55,7 +56,7 @@ buildPythonPackage (finalAttrs: {
       src
       sourceRoot
       ;
-    hash = "sha256-geWpbEa5xywjA2RAEmhrsu0miOmfmNHHaNdJwAPjnVM=";
+    hash = "sha256-HtKqj7KcTrV1P4wi7wy24NwcSUgARrfht7uohh/JXnY=";
   };
 
   # `lance-linalg`'s AVX-512 VNNI u8-distance kernels call `_mm512_dpbusd_epi32` /
@@ -118,6 +119,7 @@ buildPythonPackage (finalAttrs: {
     pillow
     polars
     psutil
+    pytest-xdist
     pytestCheckHook
     tqdm
   ]
