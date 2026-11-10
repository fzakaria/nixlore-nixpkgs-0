From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pycryptodome: 3.23.0 -> 3.24.1
Date: Tue, 10 Nov 2026 20:53:47 +0000
Message-ID: <586389.patch.fcc6131926c6@nixpkgs.nixlore.dev>
In-Reply-To: <586389@nixpkgs.nixlore.dev>
References: <586389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586389/commits/fcc6131926c65672ca00e800007566764d0122e8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Legrandin/pycryptodome/compare/v3.23.0...v3.24.1

Changelog: https://github.com/Legrandin/pycryptodome/blob/v3.24.1/Changelog.rst
---
 pkgs/development/python-modules/pycryptodome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycryptodome/default.nix b/pkgs/development/python-modules/pycryptodome/default.nix
index d35207c1feee..d450b1be74e4 100644
--- a/pkgs/development/python-modules/pycryptodome/default.nix
+++ b/pkgs/development/python-modules/pycryptodome/default.nix
@@ -12,14 +12,14 @@ let
 in
 buildPythonPackage rec {
   pname = "pycryptodome";
-  version = "3.23.0";
+  version = "3.24.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Legrandin";
     repo = "pycryptodome";
     tag = "v${version}";
-    hash = "sha256-x8QkRBwM/H/n7yHGjE8UfBhOzkGr0PBixe9g4EuZLUg=";
+    hash = "sha256-ZJ71vVqSeDg6TL8UTKjTQ+2RM8kb4aIgAev7CEqEWEI=";
   };
 
   postPatch = ''
