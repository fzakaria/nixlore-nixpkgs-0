From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bonsai: 1.5.5 -> 1.6.0
Date: Wed, 02 Dec 2026 17:45:38 +0000
Message-ID: <596725.patch.bfb1839d1184@nixpkgs.nixlore.dev>
In-Reply-To: <596725@nixpkgs.nixlore.dev>
References: <596725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596725/commits/bfb1839d11840b29cc8f046eaf6a50841df662b4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/noirello/bonsai/compare/v1.5.5...v1.6.0

Changelog: https://github.com/noirello/bonsai/blob/v1.6.0/CHANGELOG.rst
---
 pkgs/development/python-modules/bonsai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bonsai/default.nix b/pkgs/development/python-modules/bonsai/default.nix
index 1fe80d5065b1..216d3b665cb0 100644
--- a/pkgs/development/python-modules/bonsai/default.nix
+++ b/pkgs/development/python-modules/bonsai/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "bonsai";
-  version = "1.5.5";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "noirello";
     repo = "bonsai";
     tag = "v${version}";
-    hash = "sha256-q0BE1TuxiS01Z83dqDH54XzRgdF3ZszRBJsMIfsvTeU=";
+    hash = "sha256-FaHzdMa62lP6PBN1R29kDfypAaGqwlioJAFRSTiBq+0=";
   };
 
   build-system = [ setuptools ];
