From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.nicegui: 3.0.3 -> 3.1.0
Date: Sat, 25 Oct 2025 12:12:58 +0000
Message-ID: <455521.patch.a86da4ff896d@nixpkgs.nixlore.dev>
In-Reply-To: <455521@nixpkgs.nixlore.dev>
References: <455521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455521/commits/a86da4ff896da68e51fa40b9a1e8645ed2cf6aa2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zauberzeug/nicegui/releases/tag/v3.1.0
---
 pkgs/development/python-modules/nicegui/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nicegui/default.nix b/pkgs/development/python-modules/nicegui/default.nix
index 6e7df1b08d37..21535d27fe8a 100644
--- a/pkgs/development/python-modules/nicegui/default.nix
+++ b/pkgs/development/python-modules/nicegui/default.nix
@@ -19,6 +19,7 @@
   pkgs,
   plotly,
   poetry-core,
+  poetry-dynamic-versioning,
   polars,
   pyecharts,
   pygments,
@@ -42,20 +43,21 @@
 
 buildPythonPackage rec {
   pname = "nicegui";
-  version = "3.0.3";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zauberzeug";
     repo = "nicegui";
     tag = "v${version}";
-    hash = "sha256-tD12XUyIk2lSJwEN78EWmI2pHvpriycMvQ/v8Aphods=";
+    hash = "sha256-otHPWOdTrlmf2VQUOhr3196MhN6ihk97y5sOEmnXuAw=";
   };
 
   pythonRelaxDeps = [ "requests" ];
 
   build-system = [
     poetry-core
+    poetry-dynamic-versioning
     setuptools
   ];
 
