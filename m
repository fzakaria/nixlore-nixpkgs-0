From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.napari-npe2: 0.8.0 -> 0.8.1
Date: Wed, 01 Apr 2026 08:18:42 +0000
Message-ID: <505641.patch.451cb0f68406@nixpkgs.nixlore.dev>
In-Reply-To: <505641@nixpkgs.nixlore.dev>
References: <505641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505641/commits/451cb0f68406bbfae89b07016d79b91cf0c807d4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/napari/npe2/compare/v0.8.0...v0.8.1

Changelog: https://github.com/napari/npe2/releases/tag/v0.8.1
---
 pkgs/development/python-modules/napari-npe2/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/napari-npe2/default.nix b/pkgs/development/python-modules/napari-npe2/default.nix
index 47970169b677..a5db48cec83d 100644
--- a/pkgs/development/python-modules/napari-npe2/default.nix
+++ b/pkgs/development/python-modules/napari-npe2/default.nix
@@ -15,6 +15,7 @@
   pydantic-extra-types,
   pyyaml,
   rich,
+  tomli,
   tomli-w,
   typer,
 
@@ -33,14 +34,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "napari-npe2";
-  version = "0.8.0";
+  version = "0.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "napari";
     repo = "npe2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aZOs9wTYcblt9EZftYHKFWI/GvpZcC2KqVTAis15+Iw=";
+    hash = "sha256-cR7hf5v+RgcENY3rSHnOB4E/TONVYvHKS5i3Kv1Sbuc=";
   };
 
   build-system = [
@@ -56,6 +57,7 @@ buildPythonPackage (finalAttrs: {
     pydantic-extra-types
     pyyaml
     rich
+    tomli
     tomli-w
     typer
   ];
