From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scs: 3.3.1 -> 3.3.2
Date: Mon, 16 Nov 2026 15:07:11 +0000
Message-ID: <589057.patch.9819a37cf5df@nixpkgs.nixlore.dev>
In-Reply-To: <589057@nixpkgs.nixlore.dev>
References: <589057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589057/commits/9819a37cf5df5923cae9d44ce5e0446c1007594e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cvxgrp/scs/compare/3.3.1...3.3.2

Changelog: https://github.com/cvxgrp/scs/releases/tag/3.3.2
---
 pkgs/by-name/sc/scs/package.nix                 | 4 ++--
 pkgs/development/python-modules/scs/default.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scs/package.nix b/pkgs/by-name/sc/scs/package.nix
index 51e4096cbda0..ebd1f1566196 100644
--- a/pkgs/by-name/sc/scs/package.nix
+++ b/pkgs/by-name/sc/scs/package.nix
@@ -14,7 +14,7 @@ assert (!blas.isILP64) && (!lapack.isILP64);
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "scs";
-  version = "3.3.1";
+  version = "3.3.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "cvxgrp";
     repo = "scs";
     tag = finalAttrs.version;
-    hash = "sha256-vk9S4ZKuFg/MWNDlO/Wxmvqg9jrJy29YZcoDrL7gwDs=";
+    hash = "sha256-WjyNL2l3J75Jao/0YjUvqgc2WZtuZyyFMebtdYn2ba4=";
   };
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/development/python-modules/scs/default.nix b/pkgs/development/python-modules/scs/default.nix
index e52ea5cfa88f..cbba94b9f8ff 100644
--- a/pkgs/development/python-modules/scs/default.nix
+++ b/pkgs/development/python-modules/scs/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
     repo = "scs-python";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-bwES05yte1fKN1D2NATneBFYpPhurf3ighQMeRPsxr4=";
+    hash = "sha256-GqaPHYjdizB+5TfnuukHgQgSk/8HQuk5P9WYR9Upevg=";
   };
 
   postPatch = ''
