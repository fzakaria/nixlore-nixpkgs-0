From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ttls: 1.10.0 -> 1.11.1
Date: Sat, 15 Aug 2026 20:44:38 +0000
Message-ID: <553111.patch.592fdd0add25@nixpkgs.nixlore.dev>
In-Reply-To: <553111@nixpkgs.nixlore.dev>
References: <553111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553111/commits/592fdd0add2599d694f8e40f30d0077f1d6e78b9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jschlyter/ttls/compare/v1.10.0...v1.11.1

Changelog: https://github.com/jschlyter/ttls/blob/v1.11.1/CHANGES.md
---
 pkgs/development/python-modules/ttls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ttls/default.nix b/pkgs/development/python-modules/ttls/default.nix
index 7a1cc3be459f..c22056a96817 100644
--- a/pkgs/development/python-modules/ttls/default.nix
+++ b/pkgs/development/python-modules/ttls/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "ttls";
-  version = "1.10.0";
+  version = "1.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jschlyter";
     repo = "ttls";
     tag = "v${version}";
-    hash = "sha256-ETqjL7pl/FekzMusBtq8jMr72/j7Dy/zadcObSNaKqU=";
+    hash = "sha256-RmfaDVpficgeQVy+mdlUhM8foUUyW/Z17IZmteYpFmo=";
   };
 
   build-system = [
