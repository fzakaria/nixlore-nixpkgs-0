From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bcftools: 1.22 -> 1.23.1
Date: Wed, 29 Apr 2026 20:35:07 +0000
Message-ID: <514848.patch.1424afc4dd0f@nixpkgs.nixlore.dev>
In-Reply-To: <514848@nixpkgs.nixlore.dev>
References: <514848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514848/commits/1424afc4dd0f2843bf16b2d672811d197267a785
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/samtools/bcftools/compare/1.22...1.23.1
Changelogs:
> https://github.com/samtools/bcftools/releases/tag/1.23.1
> https://github.com/samtools/bcftools/releases/tag/1.23
> https://github.com/samtools/bcftools/releases/tag/1.22.1
---
 pkgs/by-name/bc/bcftools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bc/bcftools/package.nix b/pkgs/by-name/bc/bcftools/package.nix
index 86124012879c..c29bf7377fd8 100644
--- a/pkgs/by-name/bc/bcftools/package.nix
+++ b/pkgs/by-name/bc/bcftools/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bcftools";
-  version = "1.22";
+  version = "1.23.1";
 
   src = fetchFromGitHub {
     owner = "samtools";
     repo = "bcftools";
     tag = finalAttrs.version;
-    hash = "sha256-S+FuqjiOf38sAQKWYOixv/MlXGnuDmkx9z4Co/pk/eM=";
+    hash = "sha256-JImEnlfVMMXBvj24SGlF3Pvv58NjGW1FkItpZX/mwio=";
   };
 
   nativeBuildInputs = [
