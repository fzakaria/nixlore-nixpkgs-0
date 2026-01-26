From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymc: 5.27.0 -> 5.27.1
Date: Mon, 26 Jan 2026 14:44:48 +0000
Message-ID: <484043.patch.a7af578b5aa7@nixpkgs.nixlore.dev>
In-Reply-To: <484043@nixpkgs.nixlore.dev>
References: <484043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484043/commits/a7af578b5aa7604ea9cda14795f149dd85534594
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymc-devs/pymc/compare/v5.27.0...v5.27.1

Changelog: https://github.com/pymc-devs/pymc/releases/tag/v5.27.1
---
 pkgs/development/python-modules/pymc/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pymc/default.nix b/pkgs/development/python-modules/pymc/default.nix
index b82016a48fb6..000846fc8358 100644
--- a/pkgs/development/python-modules/pymc/default.nix
+++ b/pkgs/development/python-modules/pymc/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pymc";
-  version = "5.27.0";
+  version = "5.27.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymc-devs";
     repo = "pymc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wBeWydrHrF+wNZnqWa2k8tCaUvjcoiSrmY85LUhrQds=";
+    hash = "sha256-9SPRt1R36pvsGOS0UUH3Ts/3D7W46nPnLbRc2XnU0xE=";
   };
 
   build-system = [
@@ -38,9 +38,6 @@ buildPythonPackage (finalAttrs: {
     versioneer
   ];
 
-  pythonRelaxDeps = [
-    "pytensor"
-  ];
   dependencies = [
     arviz
     cachetools
