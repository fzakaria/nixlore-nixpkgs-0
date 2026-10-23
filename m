From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flashinfer-python: 0.7.2 -> 0.7.2.post1
Date: Fri, 23 Oct 2026 18:47:26 +0000
Message-ID: <577979.patch.be48a340e7ee@nixpkgs.nixlore.dev>
In-Reply-To: <577979@nixpkgs.nixlore.dev>
References: <577979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577979/commits/be48a340e7ee8326557ee54fa00cc329a32fc128
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/flashinfer-ai/flashinfer/compare/v0.7.2...v0.7.2.post1

Changelog: https://github.com/flashinfer-ai/flashinfer/releases/tag/v0.7.2.post1
---
 pkgs/development/python-modules/flashinfer-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flashinfer-python/default.nix b/pkgs/development/python-modules/flashinfer-python/default.nix
index ea5c7cc0b35c..5f0859e95765 100644
--- a/pkgs/development/python-modules/flashinfer-python/default.nix
+++ b/pkgs/development/python-modules/flashinfer-python/default.nix
@@ -49,7 +49,7 @@
 
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "flashinfer-python";
-  version = "0.7.2";
+  version = "0.7.2.post1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -58,7 +58,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     repo = "flashinfer";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-wWcx74VrmkgT3U3y+mfqSwe4H9D37W5qhevgm7H5RIQ=";
+    hash = "sha256-a63PMJ/OE9214w7Alj+RTcMZhJ3aqqQeHFTNmfWaH0s=";
   };
 
   build-system = [
