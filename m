From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harlequin: 2.16.2 -> 2.17.0
Date: Mon, 26 Oct 2026 23:28:43 +0000
Message-ID: <579432.patch.05f3bc5cedad@nixpkgs.nixlore.dev>
In-Reply-To: <579432@nixpkgs.nixlore.dev>
References: <579432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579432/commits/05f3bc5cedadb8f635d008630c452e107f0f77e0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tconbeer/harlequin/compare/v2.16.2...v2.17.0

Changelog: https://github.com/tconbeer/harlequin/releases/tag/v2.17.0
---
 pkgs/by-name/ha/harlequin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index b803924ee6ef..9351f6291540 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -13,7 +13,7 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "harlequin";
-  version = "2.16.2";
+  version = "2.17.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "tconbeer";
     repo = "harlequin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y6cIKzq7zl+k2m/3FFkM5C9l19vzXglBmPvYOx2nXZM=";
+    hash = "sha256-NfjYY+wdFuPjq9I9c6735ENRWPqRSa+UtAKMvfr0OYk=";
   };
 
   postPatch =
