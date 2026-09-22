From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syntax-highlight: 2.1.30 -> 2.1.32
Date: Tue, 22 Sep 2026 01:56:22 +0000
Message-ID: <565698.patch.fadb9adbeccc@nixpkgs.nixlore.dev>
In-Reply-To: <565698@nixpkgs.nixlore.dev>
References: <565698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565698/commits/fadb9adbeccc53f2f05be8cc402c6e4ea253662c
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sbarex/SourceCodeSyntaxHighlight/releases/tag/2.1.32
Diff: https://github.com/sbarex/SourceCodeSyntaxHighlight/compare/2.1.30...2.1.32
---
 pkgs/by-name/sy/syntax-highlight/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/syntax-highlight/package.nix b/pkgs/by-name/sy/syntax-highlight/package.nix
index 1a552f7d6d46..5e9c832cabd3 100644
--- a/pkgs/by-name/sy/syntax-highlight/package.nix
+++ b/pkgs/by-name/sy/syntax-highlight/package.nix
@@ -7,14 +7,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "syntax-highlight";
-  version = "2.1.30";
+  version = "2.1.32";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://github.com/sbarex/SourceCodeSyntaxHighlight/releases/download/${finalAttrs.version}/Syntax.Highlight.zip";
-    hash = "sha256-URjobIBo43xtc2S6Ppr88lzeTo5KdbhF2T5weUjaxsA=";
+    hash = "sha256-IZNCkUPSUddgYr+uyDgaAM3BIOTTj9fF1XsCPFXeSW8=";
     stripRoot = false;
   };
 
