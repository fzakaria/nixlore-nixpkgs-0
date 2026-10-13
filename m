From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.flake8: 7.3.0 -> 7.4.1
Date: Tue, 13 Oct 2026 16:17:25 +0000
Message-ID: <573648.patch.f58a2b4f6ab3@nixpkgs.nixlore.dev>
In-Reply-To: <573648@nixpkgs.nixlore.dev>
References: <573648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573648/commits/f58a2b4f6ab3ec164834d6ef0f3a007bf9ccbe81
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PyCQA/flake8/compare/7.3.0...7.4.1

Changelog: https://github.com/PyCQA/flake8/blob/7.4.1/docs/source/release-notes/7.4.1.rst
---
 pkgs/development/python-modules/flake8/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flake8/default.nix b/pkgs/development/python-modules/flake8/default.nix
index 40160357f658..7d13f6f02d9f 100644
--- a/pkgs/development/python-modules/flake8/default.nix
+++ b/pkgs/development/python-modules/flake8/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "flake8";
-  version = "7.3.0";
+  version = "7.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyCQA";
     repo = "flake8";
     tag = version;
-    hash = "sha256-dZFIGyjqkd+MRz9NoOEcMuR9ZshFb/h+zO2OJZsQajc=";
+    hash = "sha256-r8Wx+fE8GjwONe4dJgGww6M2nPH6bAqXcXp834epAjQ=";
   };
 
   build-system = [ setuptools ];
