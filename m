From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.qpsolvers: 4.11.0 -> 4.12.0
Date: Tue, 12 May 2026 18:15:54 +0000
Message-ID: <519501.patch.fe364b0e512f@nixpkgs.nixlore.dev>
In-Reply-To: <519501@nixpkgs.nixlore.dev>
References: <519501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519501/commits/fe364b0e512f9b9bdd1ca768a42e9a0f23856a77
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/qpsolvers/qpsolvers/compare/v4.11.0...v4.12.0

Changelog: https://github.com/qpsolvers/qpsolvers/blob/v4.12.0/CHANGELOG.md
---
 pkgs/development/python-modules/qpsolvers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qpsolvers/default.nix b/pkgs/development/python-modules/qpsolvers/default.nix
index 9c49a2f07e07..e1e5de626759 100644
--- a/pkgs/development/python-modules/qpsolvers/default.nix
+++ b/pkgs/development/python-modules/qpsolvers/default.nix
@@ -23,14 +23,14 @@
 }:
 buildPythonPackage rec {
   pname = "qpsolvers";
-  version = "4.11.0";
+  version = "4.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "qpsolvers";
     repo = "qpsolvers";
     tag = "v${version}";
-    hash = "sha256-j4GHlRXtNJxcM8xuSz+a8NwhNPg4wEyMyvhyb40QEZs=";
+    hash = "sha256-KUaDas2PIkTuy+Yi94vKm1P/n6QLPDcUXm8KjOq6JzI=";
   };
 
   build-system = [ flit-core ];
