From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.astunparse: drop not required wheel dependency
Date: Wed, 13 May 2026 18:36:29 +0000
Message-ID: <519880.patch.fbe89543131d@nixpkgs.nixlore.dev>
In-Reply-To: <519880@nixpkgs.nixlore.dev>
References: <519880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519880/commits/fbe89543131df4abbc8fb9b368bdbe0a42566e1d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/astunparse/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/astunparse/default.nix b/pkgs/development/python-modules/astunparse/default.nix
index fdff2e83ebf9..558d7bd2dea8 100644
--- a/pkgs/development/python-modules/astunparse/default.nix
+++ b/pkgs/development/python-modules/astunparse/default.nix
@@ -3,7 +3,6 @@
   fetchPypi,
   buildPythonPackage,
   six,
-  wheel,
 }:
 
 buildPythonPackage rec {
@@ -18,7 +17,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     six
-    wheel
   ];
 
   # tests not included with pypi release
