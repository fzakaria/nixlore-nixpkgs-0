From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.setuptools-git-versioning: fix eval
Date: Mon, 23 Feb 2026 22:19:45 +0000
Message-ID: <493468.patch.6fd18ccf1a8b@nixpkgs.nixlore.dev>
In-Reply-To: <493468@nixpkgs.nixlore.dev>
References: <493468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493468/commits/6fd18ccf1a8b63c6910752f063bd4423a90d3ea1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should have been removed in a merge to haskell-updates, was removed in
8ea6bde88dd8ac77d9d81135d71a075d5d691c87.
---
 .../python-modules/setuptools-git-versioning/default.nix      | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools-git-versioning/default.nix b/pkgs/development/python-modules/setuptools-git-versioning/default.nix
index 8f42413f9bb8..d9bd8d9e80b0 100644
--- a/pkgs/development/python-modules/setuptools-git-versioning/default.nix
+++ b/pkgs/development/python-modules/setuptools-git-versioning/default.nix
@@ -9,7 +9,6 @@
   pytestCheckHook,
   pytest-rerunfailures,
   setuptools,
-  tomli,
   tomli-w,
 }:
 
@@ -33,9 +32,6 @@ buildPythonPackage rec {
   build-system = [
     packaging
     setuptools
-  ]
-  ++ lib.optionals (pythonOlder "3.11") [
-    tomli
   ];
 
   dependencies = [
