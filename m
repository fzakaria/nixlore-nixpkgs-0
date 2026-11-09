From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywebtransport: 0.21.1 -> 0.22.0
Date: Mon, 09 Nov 2026 09:49:39 +0000
Message-ID: <585348.patch.d9b90bbaf759@nixpkgs.nixlore.dev>
In-Reply-To: <585348@nixpkgs.nixlore.dev>
References: <585348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585348/commits/d9b90bbaf759efced329d65124d0af2288e54e89
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wtransport/pywebtransport/compare/v0.21.1...v0.22.0

Changelog: https://github.com/wtransport/pywebtransport/blob/refs/tags/v0.22.0/CHANGELOG.md
---
 pkgs/development/python-modules/pywebtransport/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pywebtransport/default.nix b/pkgs/development/python-modules/pywebtransport/default.nix
index b9cada46a291..58a404ffc4f8 100644
--- a/pkgs/development/python-modules/pywebtransport/default.nix
+++ b/pkgs/development/python-modules/pywebtransport/default.nix
@@ -14,20 +14,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pywebtransport";
-  version = "0.21.1";
+  version = "0.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wtransport";
     repo = "pywebtransport";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VHkQffB9LC9/GJGMHfSrGixXtmAgEROUVgQexCWGvMY=";
+    hash = "sha256-saZmQCON7QQrgct720hFQ53r9mD/fo5rIBUsHl8DcYY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
     cargoRoot = "crates";
-    hash = "sha256-WfSiNZZFTYSUh5wR1yBfb0SAmngqt/XbtgH9Ycpe+wA=";
+    hash = "sha256-hOkBNzvdDNmXcDiNaK4+zxpMT2Zc2I6ekfcMma5arcM=";
   };
 
   build-system = with rustPlatform; [
