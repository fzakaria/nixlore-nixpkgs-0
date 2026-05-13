From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] python3Packages.fenics-ufl: 2025.2.1 -> 2026.1.0
Date: Wed, 13 May 2026 18:17:04 +0000
Message-ID: <519873.patch.40a4176dff76@nixpkgs.nixlore.dev>
In-Reply-To: <519873@nixpkgs.nixlore.dev>
References: <519873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519873/commits/40a4176dff767d76cf729976a811e1907103603c
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/FEniCS/ufl/compare/2025.2.1...2026.1.0

Changelog: https://github.com/FEniCS/ufl/releases/tag/2026.1.0
---
 pkgs/development/python-modules/fenics-ufl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fenics-ufl/default.nix b/pkgs/development/python-modules/fenics-ufl/default.nix
index 3770d4feff56..53cd87f976ce 100644
--- a/pkgs/development/python-modules/fenics-ufl/default.nix
+++ b/pkgs/development/python-modules/fenics-ufl/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fenics-ufl";
-  version = "2025.2.1";
+  version = "2026.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fenics";
     repo = "ufl";
     tag = finalAttrs.version;
-    hash = "sha256-7hibe/oVueK5YORhA81641b5UcE4MVyQvgVD0Fngje4=";
+    hash = "sha256-FwU9QmkyYuUfxt4v8sHFv+YNHldx1g0e/TDezijTUb4=";
   };
 
   build-system = [
