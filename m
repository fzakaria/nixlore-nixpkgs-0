From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.unidic: remove seemingly unused deps
Date: Fri, 22 May 2026 00:55:16 +0000
Message-ID: <522861.patch.6d6857476e93@nixpkgs.nixlore.dev>
In-Reply-To: <522861@nixpkgs.nixlore.dev>
References: <522861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522861/commits/6d6857476e93320df2e98c9170c16bf66ec91104
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/unidic/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/unidic/default.nix b/pkgs/development/python-modules/unidic/default.nix
index 415469fdea7c..1cda939f80f7 100644
--- a/pkgs/development/python-modules/unidic/default.nix
+++ b/pkgs/development/python-modules/unidic/default.nix
@@ -2,14 +2,11 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  mecab,
   setuptools-scm,
   requests,
   tqdm,
   wasabi,
   plac,
-  cython,
-  platformdirs,
   setuptools,
 }:
 
@@ -39,12 +36,9 @@ buildPythonPackage (finalAttrs: {
     tqdm
     wasabi
     plac
-    platformdirs
   ];
 
   nativeBuildInputs = [
-    cython
-    mecab
     setuptools-scm
   ];
 
