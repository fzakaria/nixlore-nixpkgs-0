From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldeep: 1.0.89 -> 2.0.0
Date: Thu, 19 Feb 2026 16:10:11 +0000
Message-ID: <492150.patch.4897f8fd1ceb@nixpkgs.nixlore.dev>
In-Reply-To: <492150@nixpkgs.nixlore.dev>
References: <492150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492150/commits/4897f8fd1ceb3ab7ee4d8c9445921eade234c474
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/franc-pentest/ldeep/compare/1.0.89...2.0.0

Changelog: https://github.com/franc-pentest/ldeep/releases/tag/2.0.0
---
 pkgs/by-name/ld/ldeep/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ld/ldeep/package.nix b/pkgs/by-name/ld/ldeep/package.nix
index cf5a34e95931..e93ba12dc0eb 100644
--- a/pkgs/by-name/ld/ldeep/package.nix
+++ b/pkgs/by-name/ld/ldeep/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "ldeep";
-  version = "1.0.89";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "franc-pentest";
     repo = "ldeep";
     tag = finalAttrs.version;
-    hash = "sha256-aod+0wd4Ek8mTiP4H5C5vUJ+94THMrFGDGVzWEH3G+U=";
+    hash = "sha256-WnsW50mh5ZESdk0hlsO78cREAj1FPNHRu3ivh3qUaEg=";
   };
 
   pythonRelaxDeps = [
