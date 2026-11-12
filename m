From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flashinfer-python: 0.7.3 -> 0.7.4
Date: Thu, 12 Nov 2026 23:51:02 +0000
Message-ID: <587425.patch.29fcc2dc5f63@nixpkgs.nixlore.dev>
In-Reply-To: <587425@nixpkgs.nixlore.dev>
References: <587425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587425/commits/29fcc2dc5f63cb71e96f18144b94f088dc2e6536
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/flashinfer-ai/flashinfer/compare/v0.7.3...v0.7.4

Changelog: https://github.com/flashinfer-ai/flashinfer/releases/tag/v0.7.4
---
 pkgs/development/python-modules/flashinfer-cubin/default.nix  | 2 +-
 pkgs/development/python-modules/flashinfer-python/default.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/flashinfer-cubin/default.nix b/pkgs/development/python-modules/flashinfer-cubin/default.nix
index 7d2fe1cdf46f..3feb833aee5a 100644
--- a/pkgs/development/python-modules/flashinfer-cubin/default.nix
+++ b/pkgs/development/python-modules/flashinfer-cubin/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage (finalAttrs: {
   # Not on PyPI. Listed on https://flashinfer.ai/whl/flashinfer-cubin/ (1.5 GiB, every architecture)
   src = fetchurl {
     url = "https://github.com/flashinfer-ai/flashinfer/releases/download/v${finalAttrs.version}/flashinfer_cubin-${finalAttrs.version}-py3-none-any.whl";
-    hash = "sha256-EVuWBl+i3MFnTHT8sFROwokKb6SoUZsiUdH2qz14AJM=";
+    hash = "sha256-ivYphvUujNKdHq737MY8RBwcIUvTMXUBmo9UihKLwuI=";
   };
 
   pythonImportsCheck = [ "flashinfer_cubin" ];
diff --git a/pkgs/development/python-modules/flashinfer-python/default.nix b/pkgs/development/python-modules/flashinfer-python/default.nix
index 82e6aada37aa..e2442ffb0156 100644
--- a/pkgs/development/python-modules/flashinfer-python/default.nix
+++ b/pkgs/development/python-modules/flashinfer-python/default.nix
@@ -49,7 +49,7 @@
 
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "flashinfer-python";
-  version = "0.7.3";
+  version = "0.7.4";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -57,7 +57,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     repo = "flashinfer";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-guOI+9MMisB/uvmLF5Gg7ZCJ8YLnGirJ867nz0AMnxo=";
+    hash = "sha256-3yrAWT9Bw0mdHMgagxrbd6QTucFhCIbK9f2TJSC2KJ0=";
   };
 
   patches = [
