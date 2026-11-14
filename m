From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pycryptodome: 3.23.0 -> 3.24.1
Date: Sat, 14 Nov 2026 17:30:46 +0000
Message-ID: <588284.patch.c4d6e6f9f121@nixpkgs.nixlore.dev>
In-Reply-To: <588284@nixpkgs.nixlore.dev>
References: <588284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588284/commits/c4d6e6f9f121d3f14c5c9cfc42c40fa087d1d884
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Legrandin/pycryptodome/compare/v3.23.0...v3.24.1

Changelog: https://github.com/Legrandin/pycryptodome/blob/v3.24.1/Changelog.rst
(cherry picked from commit fcc6131926c65672ca00e800007566764d0122e8)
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
