From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.gast: remove astunparse
Date: Wed, 13 May 2026 18:10:10 +0000
Message-ID: <519870.patch.61b63e8b5a57@nixpkgs.nixlore.dev>
In-Reply-To: <519870@nixpkgs.nixlore.dev>
References: <519870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519870/commits/61b63e8b5a57f9d3a75b03f698e1f31cc5ce55c5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not required since https://github.com/serge-sans-paille/gast/commit/c9d91d26a21d9951f43f4ea5beeafa682757644f
---
 pkgs/development/python-modules/gast/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/gast/default.nix b/pkgs/development/python-modules/gast/default.nix
index 35f3906c1576..8151bbace629 100644
--- a/pkgs/development/python-modules/gast/default.nix
+++ b/pkgs/development/python-modules/gast/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  astunparse,
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
@@ -22,7 +21,6 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   nativeCheckInputs = [
-    astunparse
     pytestCheckHook
   ];
 
