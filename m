From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/90] python3Packages.pyflakes: 4.0.3 -> 4.1.0
Date: Sat, 07 Nov 2026 22:41:05 +0000
Message-ID: <584726.patch.af93feebe725@nixpkgs.nixlore.dev>
In-Reply-To: <584726@nixpkgs.nixlore.dev>
References: <584726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584726/commits/af93feebe725a23b509ab51ee1a44b5357c09f07
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PyCQA/pyflakes/compare/4.0.3...4.1.0

Changelog: https://github.com/PyCQA/pyflakes/blob/4.1.0/NEWS.rst
---
 pkgs/development/python-modules/pyflakes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyflakes/default.nix b/pkgs/development/python-modules/pyflakes/default.nix
index ef7c80272362..a596998d3523 100644
--- a/pkgs/development/python-modules/pyflakes/default.nix
+++ b/pkgs/development/python-modules/pyflakes/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyflakes";
-  version = "4.0.3";
+  version = "4.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyCQA";
     repo = "pyflakes";
     tag = version;
-    hash = "sha256-uVNVSjaGuH2JRMnNBvrP6uvMu1ywhXvubpXgkVA1jZs=";
+    hash = "sha256-Z8m4IaTr0+3C15O05G24LT2iNhvWebKhfoaaK0DfWWI=";
   };
 
   build-system = [ setuptools ];
