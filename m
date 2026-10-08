From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.debugpy: 1.8.21 -> 1.8.22
Date: Thu, 08 Oct 2026 05:17:17 +0000
Message-ID: <571614.patch.ddba14c14bb1@nixpkgs.nixlore.dev>
In-Reply-To: <571614@nixpkgs.nixlore.dev>
References: <571614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571614/commits/ddba14c14bb15b031af46dd7b2d5ac4a5318bcc6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/debugpy/compare/v1.8.21...v1.8.22

Changelog: https://github.com/microsoft/debugpy/releases/tag/v1.8.22
---
 pkgs/development/python-modules/debugpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
index 17373e25ec6a..3e91f4bdf291 100644
--- a/pkgs/development/python-modules/debugpy/default.nix
+++ b/pkgs/development/python-modules/debugpy/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage rec {
   pname = "debugpy";
-  version = "1.8.21";
+  version = "1.8.22";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -42,7 +42,7 @@ buildPythonPackage rec {
       sed -i 's/git_refnames = "[^"]*"/git_refnames = " (tag: ${src.tag})"/' "$out/src/debugpy/_version.py"
     '';
 
-    hash = "sha256-7XM476tfL6QLCHB1kwlbN/dmlgnjuTE+ulQ9yOHfgEE=";
+    hash = "sha256-gH+MDKiPQpZm32wF48toJEI8804xYqSdTera8SheuOU=";
   };
 
   patches = [
