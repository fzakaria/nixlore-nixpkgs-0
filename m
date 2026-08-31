From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] harlequin: 2.12.1 -> 2.12.2
Date: Mon, 31 Aug 2026 21:10:33 +0000
Message-ID: <558550.patch.b7a555d998ac@nixpkgs.nixlore.dev>
In-Reply-To: <558550@nixpkgs.nixlore.dev>
References: <558550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558550/commits/b7a555d998acffc8040c02d94af32048e57d3838
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tconbeer/harlequin/compare/v2.12.1...v2.12.2

Changelog: https://github.com/tconbeer/harlequin/releases/tag/v2.12.2
---
 pkgs/by-name/ha/harlequin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index c4a8e0fb50da..59dc55a28a99 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -13,7 +13,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "harlequin";
-  version = "2.12.1";
+  version = "2.12.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "tconbeer";
     repo = "harlequin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fMVoS2SXfQ4BTeMX6MiCEVgAzc/uQrCYkjdC2lYZ7TY=";
+    hash = "sha256-IJeJMIB1+8/1p+ZhUf/EHm+zwsB8n5YRIHfd+a/WjQk=";
   };
 
   build-system = with python3Packages; [ hatchling ];
