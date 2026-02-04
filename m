From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.arviz: 0.23.1 -> 0.23.4
Date: Wed, 04 Feb 2026 00:23:49 +0000
Message-ID: <486770.patch.5bfaf88e2ce1@nixpkgs.nixlore.dev>
In-Reply-To: <486770@nixpkgs.nixlore.dev>
References: <486770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486770/commits/5bfaf88e2ce11229ef638e4108616d466932358c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arviz-devs/arviz/compare/v0.23.1...v0.24.0

Changelog: https://github.com/arviz-devs/arviz/blob/v0.24.0/CHANGELOG.md
---
 pkgs/development/python-modules/arviz/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
index 02e9fbcd0593..dc5522b98276 100644
--- a/pkgs/development/python-modules/arviz/default.nix
+++ b/pkgs/development/python-modules/arviz/default.nix
@@ -16,6 +16,7 @@
   matplotlib,
   numpy,
   pandas,
+  platformdirs,
   scipy,
   typing-extensions,
   xarray,
@@ -41,14 +42,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "arviz";
-  version = "0.23.1";
+  version = "0.23.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "arviz-devs";
     repo = "arviz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-twAYCH8jsOnXVD3+sstOLEGG1Enbq8M8ZQWffFVzS48=";
+    hash = "sha256-YQ5i+CSuznbWAQ29jgqrOs+zgOAS5U4wSNEIquJQkvY=";
   };
 
   nativeBuildInputs = [
@@ -69,6 +70,7 @@ buildPythonPackage (finalAttrs: {
     matplotlib
     numpy
     pandas
+    platformdirs
     scipy
     typing-extensions
     xarray
