From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] harlequin: 2.17.0 -> 2.18.0
Date: Sun, 29 Nov 2026 12:28:52 +0000
Message-ID: <595015.patch.73aaddc25a08@nixpkgs.nixlore.dev>
In-Reply-To: <595015@nixpkgs.nixlore.dev>
References: <595015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595015/commits/73aaddc25a0805932d06f1f6f257c1f539a7d25f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tconbeer/harlequin/compare/v2.17.0...v2.18.0

Changelog: https://github.com/tconbeer/harlequin/releases/tag/v2.18.0
---
 pkgs/by-name/ha/harlequin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index e29c82d24c8c..9ed5fd658c3e 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -13,14 +13,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "harlequin";
-  version = "2.17.0";
+  version = "2.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tconbeer";
     repo = "harlequin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NfjYY+wdFuPjq9I9c6735ENRWPqRSa+UtAKMvfr0OYk=";
+    hash = "sha256-axu8+4ejgTRvhU3AI6kiopMoNJEfNo1dPFB9WpeTIls=";
   };
 
   postPatch =
