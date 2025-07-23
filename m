From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.symfc: 1.3.3 -> 1.5.4
Date: Wed, 23 Jul 2025 10:18:51 +0000
Message-ID: <427707.patch.478adb878b25@nixpkgs.nixlore.dev>
In-Reply-To: <427707@nixpkgs.nixlore.dev>
References: <427707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427707/commits/478adb878b253893e7edaec94e6567702c3d9e00
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/symfc/symfc/compare/refs/tags/v1.3.3...refs/tags/v1.5.4

Changelog: https://github.com/symfc/symfc/releases/tag/v1.5.4
---
 pkgs/development/python-modules/symfc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/symfc/default.nix b/pkgs/development/python-modules/symfc/default.nix
index ce8f4cd947bb..085305c84711 100644
--- a/pkgs/development/python-modules/symfc/default.nix
+++ b/pkgs/development/python-modules/symfc/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "symfc";
-  version = "1.3.3";
+  version = "1.5.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "symfc";
     repo = "symfc";
     tag = "v${version}";
-    hash = "sha256-ec/HFs3txVtu46llTmcfDF8j0+mTkozdu7+RsZXaAGE=";
+    hash = "sha256-SGFKbOVi5cVw+8trXrSnO0v2obpJBZrj+7yXk7hK+1s=";
   };
 
   build-system = [
