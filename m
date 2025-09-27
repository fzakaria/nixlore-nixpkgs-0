From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.datasalad: 0.5.0 -> 0.6.0
Date: Sat, 27 Sep 2025 18:53:58 +0000
Message-ID: <446736.patch.55d1371622a9@nixpkgs.nixlore.dev>
In-Reply-To: <446736@nixpkgs.nixlore.dev>
References: <446736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446736/commits/55d1371622a9f022f5f9e0525011faedda164c09
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/datalad/datasalad/compare/v0.5.0...v0.6.0

Changelog: https://github.com/datalad/datasalad/blob/main/CHANGELOG.md
---
 pkgs/development/python-modules/datasalad/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datasalad/default.nix b/pkgs/development/python-modules/datasalad/default.nix
index 9ea994007bed..dedae58d34a2 100644
--- a/pkgs/development/python-modules/datasalad/default.nix
+++ b/pkgs/development/python-modules/datasalad/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "datasalad";
-  version = "0.5.0";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "datalad";
     repo = "datasalad";
     tag = "v${version}";
-    hash = "sha256-v0qq9uzO2nD2RZ9LlmBzs3OOAriylrq9mcmgpDga4gw=";
+    hash = "sha256-w00QY6oz0FgfgdY3f+mVRRnsOT0WJZV64ymgsXAINac=";
   };
 
   build-system = [
