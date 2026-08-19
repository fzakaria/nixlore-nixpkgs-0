From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygitguardian: 1.33.1 -> 1.34.0
Date: Wed, 19 Aug 2026 19:06:39 +0000
Message-ID: <554416.patch.924934a38e4b@nixpkgs.nixlore.dev>
In-Reply-To: <554416@nixpkgs.nixlore.dev>
References: <554416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554416/commits/924934a38e4b49888895f8aeb2782ca731ee4627
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/GitGuardian/py-gitguardian/blob/v1.34.0/CHANGELOG.md
---
 pkgs/development/python-modules/pygitguardian/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygitguardian/default.nix b/pkgs/development/python-modules/pygitguardian/default.nix
index 4762d13a4298..ee0ab0b3fbb9 100644
--- a/pkgs/development/python-modules/pygitguardian/default.nix
+++ b/pkgs/development/python-modules/pygitguardian/default.nix
@@ -9,20 +9,21 @@
   requests,
   responses,
   setuptools,
+  typeguard,
   typing-extensions,
   vcrpy,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pygitguardian";
-  version = "1.33.1";
+  version = "1.34.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GitGuardian";
     repo = "py-gitguardian";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-K0hsOfU0tCvjTjOFaDrYNATO31YgbfgAYkZh1DxQNIw=";
+    hash = "sha256-vjD4RZSV1CN7QaYJYrs/K+2Ax+Mac27bTJ4SQJQHEgU=";
   };
 
   build-system = [ pdm-backend ];
@@ -32,6 +33,7 @@ buildPythonPackage (finalAttrs: {
     marshmallow-dataclass
     requests
     setuptools
+    typeguard
     typing-extensions
   ];
 
