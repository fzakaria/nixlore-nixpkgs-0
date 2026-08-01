From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dask: 2026.7.0 -> 2026.7.1
Date: Sat, 01 Aug 2026 21:01:49 +0000
Message-ID: <548208.patch.72d5101ce9b0@nixpkgs.nixlore.dev>
In-Reply-To: <548208@nixpkgs.nixlore.dev>
References: <548208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548208/commits/72d5101ce9b013b9505fb3ed42736e566dd7aa24
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dask/dask/compare/2026.7.0...2026.7.1

Changelog: https://docs.dask.org/en/latest/changelog.html
---
 pkgs/development/python-modules/dask/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
index e767f05cd464..3c83bd0e6eda 100644
--- a/pkgs/development/python-modules/dask/default.nix
+++ b/pkgs/development/python-modules/dask/default.nix
@@ -44,7 +44,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dask";
-  version = "2026.7.0";
+  version = "2026.7.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -52,7 +52,7 @@ buildPythonPackage (finalAttrs: {
     owner = "dask";
     repo = "dask";
     tag = finalAttrs.version;
-    hash = "sha256-Lp8l4luwCGUmLWzwhAYBn8lrXH2bLTnMO7JCD+TqrKU=";
+    hash = "sha256-Hh3QMSLMn7xCbwoiu4gjjF590YXZfiG5rp20kWX+Kms=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
