From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.roma: 1.6.0 -> 1.8.0
Date: Wed, 04 Nov 2026 13:57:43 +0000
Message-ID: <583193.patch.65805b65ab20@nixpkgs.nixlore.dev>
In-Reply-To: <583193@nixpkgs.nixlore.dev>
References: <583193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583193/commits/65805b65ab2023e76d730614098978694fa4d852
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/naver/roma/compare/v1.6.0...v1.8.0

Changelog: https://naver.github.io/roma/#changelog
---
 pkgs/development/python-modules/roma/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/roma/default.nix b/pkgs/development/python-modules/roma/default.nix
index 9e4dcf359197..af1177a5e471 100644
--- a/pkgs/development/python-modules/roma/default.nix
+++ b/pkgs/development/python-modules/roma/default.nix
@@ -4,24 +4,26 @@
   fetchFromGitHub,
   pytestCheckHook,
   setuptools,
+  setuptools-scm,
   numpy,
   torch,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "roma";
-  version = "1.6.0";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "naver";
     repo = "roma";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oHGlbce/qfrEuikPK2LfRsNbQXJ/WJZTYW85FmxGnP4=";
+    hash = "sha256-Y8pctpPCNy+Bl8dn9h37uRFL+Iz8yRk1D7wedmDErPc=";
   };
 
   build-system = [
     setuptools
+    setuptools-scm
   ];
 
   dependencies = [
