From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pytest-gitconfig: 0.8.0 -> 0.9.0
Date: Mon, 05 Jan 2026 12:20:16 +0000
Message-ID: <477130.patch.9de8b096dafe@nixpkgs.nixlore.dev>
In-Reply-To: <477130@nixpkgs.nixlore.dev>
References: <477130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477130/commits/9de8b096dafeabcc509896068e07e117e48950bb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/noirbizarre/pytest-gitconfig/compare/0.8.0...0.9.0

Changelog: https://github.com/noirbizarre/pytest-gitconfig/blob/refs/tags/0.9.0/CHANGELOG.md
---
 pkgs/development/python-modules/pytest-gitconfig/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-gitconfig/default.nix b/pkgs/development/python-modules/pytest-gitconfig/default.nix
index b1f5e4206e50..ed815f658cf6 100644
--- a/pkgs/development/python-modules/pytest-gitconfig/default.nix
+++ b/pkgs/development/python-modules/pytest-gitconfig/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pytest-gitconfig";
-  version = "0.8.0";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "noirbizarre";
     repo = "pytest-gitconfig";
     tag = version;
-    hash = "sha256-5DfG74mEvsWHH2xPyG1mNcWp9/DgpveLbaSEOoRzD+g=";
+    hash = "sha256-z3W9AL74i47k/eYCbFMn3foVaD2h7lFrGzyOnbDwkyc=";
   };
 
   build-system = [ pdm-backend ];
