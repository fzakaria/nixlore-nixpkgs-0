From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.onnxconverter-common: 1.15.0 -> 0.16.0
Date: Tue, 26 Aug 2025 22:14:08 +0000
Message-ID: <437307.patch.5c980855c5e0@nixpkgs.nixlore.dev>
In-Reply-To: <437307@nixpkgs.nixlore.dev>
References: <437307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437307/commits/5c980855c5e0f67593a6fae39678fca3f1f77917
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/onnxconverter-common/compare/v1.15.0...v0.16.0

Changelog: https://github.com/microsoft/onnxconverter-common/releases/tag/v0.16.0
---
 .../python-modules/onnxconverter-common/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onnxconverter-common/default.nix b/pkgs/development/python-modules/onnxconverter-common/default.nix
index f1abe38004fd..69856d6e2fe8 100644
--- a/pkgs/development/python-modules/onnxconverter-common/default.nix
+++ b/pkgs/development/python-modules/onnxconverter-common/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "onnxconverter-common";
-  version = "1.15.0";
+  version = "0.16.0";
 
   pyproject = true;
 
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "microsoft";
     repo = "onnxconverter-common";
     tag = "v${version}";
-    hash = "sha256-e4rk1qTTSEFu+g/cP+RmMUqxkBQfodIpr2CVK24DPv4=";
+    hash = "sha256-M62mbIqFwnPdRlf6J8DrNRhLH0uHns51K/pWnWLxI5Q=";
   };
 
   build-system = [
