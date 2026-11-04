From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypalazzetti: 0.1.20 -> 0.1.21
Date: Wed, 04 Nov 2026 23:10:35 +0000
Message-ID: <583371.patch.47e555caaca9@nixpkgs.nixlore.dev>
In-Reply-To: <583371@nixpkgs.nixlore.dev>
References: <583371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583371/commits/47e555caaca94d5d59ed1d25014b22f6081c823e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dotvav/py-palazzetti-api/compare/v0.1.20...v0.1.21

Changelog: https://github.com/dotvav/py-palazzetti-api/blob/refs/tags/v0.1.21/CHANGELOG.md
---
 pkgs/development/python-modules/pypalazzetti/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypalazzetti/default.nix b/pkgs/development/python-modules/pypalazzetti/default.nix
index 674b8d96fa0f..867e1790991a 100644
--- a/pkgs/development/python-modules/pypalazzetti/default.nix
+++ b/pkgs/development/python-modules/pypalazzetti/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pypalazzetti";
-  version = "0.1.20";
+  version = "0.1.21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dotvav";
     repo = "py-palazzetti-api";
     tag = "v${version}";
-    hash = "sha256-jDsDa/5QFi4HUSagFHG73+Aj5BPOC8UNO+k7XxLZawk=";
+    hash = "sha256-kk/gc99vPFQbHiSs0YZDLRZnf+6VjbLp7itx9DG393c=";
   };
 
   build-system = [ setuptools ];
