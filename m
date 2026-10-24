From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.faust-cchardet: 2.2.1 -> 3.2.0
Date: Sat, 24 Oct 2026 23:29:34 +0000
Message-ID: <578564.patch.c4ee464686e4@nixpkgs.nixlore.dev>
In-Reply-To: <578564@nixpkgs.nixlore.dev>
References: <578564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578564/commits/c4ee464686e41deb40bb01a4a325db919a18b745
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/faust-streaming/cChardet/compare/v2.2.1...v3.2.0

Changelog: https://github.com/faust-streaming/cChardet/blob/v3.2.0/CHANGES.rst
---
 pkgs/development/python-modules/faust-cchardet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/faust-cchardet/default.nix b/pkgs/development/python-modules/faust-cchardet/default.nix
index d0e6cd163a63..de45163f2e06 100644
--- a/pkgs/development/python-modules/faust-cchardet/default.nix
+++ b/pkgs/development/python-modules/faust-cchardet/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "faust-cchardet";
-  version = "2.2.1";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     repo = "cChardet";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-m/wa41dhLFmRg20iAn1YkXVCIubp5bT4PI+YuUIK3Wc=";
+    hash = "sha256-jXMf553NsgXgjuvEMKEst8s8k6nE5868DvUPV3Udvvk=";
   };
 
   build-system = [
