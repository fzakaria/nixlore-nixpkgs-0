From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fints: 5.0.0 -> 5.0.1
Date: Tue, 13 Oct 2026 16:30:28 +0000
Message-ID: <573652.patch.6d085c9540cc@nixpkgs.nixlore.dev>
In-Reply-To: <573652@nixpkgs.nixlore.dev>
References: <573652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573652/commits/6d085c9540cc779812b8849977b2a7e809035277
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/raphaelm/python-fints/compare/v5.0.0...v5.0.1
---
 pkgs/development/python-modules/fints/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fints/default.nix b/pkgs/development/python-modules/fints/default.nix
index af03514a81bc..1d1fc2af52e9 100644
--- a/pkgs/development/python-modules/fints/default.nix
+++ b/pkgs/development/python-modules/fints/default.nix
@@ -13,7 +13,7 @@
 }:
 
 buildPythonPackage rec {
-  version = "5.0.0";
+  version = "5.0.1";
   pname = "fints";
   pyproject = true;
 
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "raphaelm";
     repo = "python-fints";
     tag = "v${version}";
-    hash = "sha256-ll2+PtcGQiY5nbQTKVetd2ecDBVSXgzWP4Vzzri1Trs=";
+    hash = "sha256-ySOlASUTkCpdkl8oEGwKbX0zGrOg44V+svRLPeuXN/M=";
   };
 
   pythonRelaxDeps = [ "lxml" ];
