From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flashinfer-python: 0.7.1 -> 0.7.2
Date: Thu, 15 Oct 2026 22:51:50 +0000
Message-ID: <574635.patch.4301d4c1c794@nixpkgs.nixlore.dev>
In-Reply-To: <574635@nixpkgs.nixlore.dev>
References: <574635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574635/commits/4301d4c1c7947c30ca5b5dcd433deaa5177ac29a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/flashinfer-ai/flashinfer/compare/v0.7.1...v0.7.2

Changelog: https://github.com/flashinfer-ai/flashinfer/releases/tag/v0.7.2
---
 pkgs/development/python-modules/flashinfer-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flashinfer-python/default.nix b/pkgs/development/python-modules/flashinfer-python/default.nix
index 83f8954d7c93..ea5c7cc0b35c 100644
--- a/pkgs/development/python-modules/flashinfer-python/default.nix
+++ b/pkgs/development/python-modules/flashinfer-python/default.nix
@@ -49,7 +49,7 @@
 
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "flashinfer-python";
-  version = "0.7.1";
+  version = "0.7.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -58,7 +58,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     repo = "flashinfer";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-rUi9Tj7/PhDNU9W63ycYztFN8HuOcVNE0EgjsMJ5PrU=";
+    hash = "sha256-wWcx74VrmkgT3U3y+mfqSwe4H9D37W5qhevgm7H5RIQ=";
   };
 
   build-system = [
