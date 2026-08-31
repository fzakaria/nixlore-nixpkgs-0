From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harlequin: 2.12.0 -> 2.12.1
Date: Mon, 31 Aug 2026 08:23:18 +0000
Message-ID: <558293.patch.adf6d015bab8@nixpkgs.nixlore.dev>
In-Reply-To: <558293@nixpkgs.nixlore.dev>
References: <558293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558293/commits/adf6d015bab8dbc9587bf568aeb0fc163d2c8389
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tconbeer/harlequin/compare/v2.12.0...v2.12.1

Changelog: https://github.com/tconbeer/harlequin/releases/tag/v2.12.1
---
 pkgs/by-name/ha/harlequin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index 9a3b5725cc1b..c4a8e0fb50da 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -13,7 +13,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "harlequin";
-  version = "2.12.0";
+  version = "2.12.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "tconbeer";
     repo = "harlequin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5nBR3PRTGTWXfPhXVrkWCkQsz0fF492GnYyJJTQFs7I=";
+    hash = "sha256-fMVoS2SXfQ4BTeMX6MiCEVgAzc/uQrCYkjdC2lYZ7TY=";
   };
 
   build-system = with python3Packages; [ hatchling ];
