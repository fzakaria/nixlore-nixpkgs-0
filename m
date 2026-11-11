From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oracledb: 26.0.1 -> 26.1.0
Date: Wed, 11 Nov 2026 00:25:29 +0000
Message-ID: <586497.patch.a61c8edf211c@nixpkgs.nixlore.dev>
In-Reply-To: <586497@nixpkgs.nixlore.dev>
References: <586497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586497/commits/a61c8edf211cf8c815549a56b4400b00f499acfe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/oracle/python-oracledb/compare/v26.0.1...v26.1.0

Changelog: https://github.com/oracle/python-oracledb/blob/v26.1.0/doc/src/release_notes.rst
---
 pkgs/development/python-modules/oracledb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oracledb/default.nix b/pkgs/development/python-modules/oracledb/default.nix
index 97f9d6a4500e..255843523734 100644
--- a/pkgs/development/python-modules/oracledb/default.nix
+++ b/pkgs/development/python-modules/oracledb/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "oracledb";
-  version = "26.0.1";
+  version = "26.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
     repo = "python-oracledb";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-PeXgi03CO6pMtxll1BsCCygMhzKBn1C0+gzvRDfedcA=";
+    hash = "sha256-GVzdqsDAQNeRPLDWwFNhOM+P/VZlQpLdNAv5QzHG438=";
   };
 
   build-system = [
