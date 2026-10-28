From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.executorch: 1.5.0 -> 1.5.1
Date: Wed, 28 Oct 2026 09:33:49 +0000
Message-ID: <579983.patch.89993f88a23c@nixpkgs.nixlore.dev>
In-Reply-To: <579983@nixpkgs.nixlore.dev>
References: <579983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579983/commits/89993f88a23c5330453746e2aebc06b463492822
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/executorch/compare/v1.5.0...v1.5.1

Changelog: https://github.com/pytorch/executorch/releases/tag/v1.5.1
---
 pkgs/development/python-modules/executorch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/executorch/default.nix b/pkgs/development/python-modules/executorch/default.nix
index 894069746dfa..436d63a0eb50 100644
--- a/pkgs/development/python-modules/executorch/default.nix
+++ b/pkgs/development/python-modules/executorch/default.nix
@@ -67,7 +67,7 @@ let
 in
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "executorch";
-  version = "1.5.0";
+  version = "1.5.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -81,7 +81,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     name = "executorch";
 
     fetchSubmodules = true;
-    hash = "sha256-wxv+lQ7Cb/S0hDuLHVv6uG+xr8KqfCH2ZEgLosn4Ovw=";
+    hash = "sha256-+veDPlKEi4vEUjgjDSq751NFfSiGtAbkubNShEF25to=";
   };
 
   postPatch =
