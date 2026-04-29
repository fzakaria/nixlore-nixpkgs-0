From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] samtools: 1.22.1 -> 1.23.1
Date: Wed, 29 Apr 2026 20:35:06 +0000
Message-ID: <514848.patch.143c7fb2dbb0@nixpkgs.nixlore.dev>
In-Reply-To: <514848@nixpkgs.nixlore.dev>
References: <514848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514848/commits/143c7fb2dbb09c7b6ad8af8c044a9542c2433a1f
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/samtools/samtools/compare/1.22.1...1.23.1
Changelogs:
> https://github.com/samtools/samtools/releases/tag/1.23.1
> https://github.com/samtools/samtools/releases/tag/1.23
> https://github.com/samtools/samtools/releases/tag/1.22.2
---
 pkgs/by-name/sa/samtools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/samtools/package.nix b/pkgs/by-name/sa/samtools/package.nix
index 46581e2e655f..98266f2b9c96 100644
--- a/pkgs/by-name/sa/samtools/package.nix
+++ b/pkgs/by-name/sa/samtools/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "samtools";
-  version = "1.22.1";
+  version = "1.23.1";
 
   src = fetchurl {
     url = "https://github.com/samtools/samtools/releases/download/${finalAttrs.version}/samtools-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-Aqpc0LpS4GwggAVOBZ19d6iF3+lxfDHNid/npAR+2g4=";
+    hash = "sha256-MiZhmKS8am3zldhSZojJaX2cjkcviIx0n93i4I6ojdI=";
   };
 
   # tests require `bgzip` from the htslib package
