From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-xbox: 0.1.3 -> 0.2.0
Date: Tue, 03 Mar 2026 05:08:50 +0000
Message-ID: <496093.patch.c8870627df75@nixpkgs.nixlore.dev>
In-Reply-To: <496093@nixpkgs.nixlore.dev>
References: <496093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496093/commits/c8870627df758cb41cff1ae2911bc83dfc197d10
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tr4nt0r/python-xbox/compare/v0.1.3...v0.2.0

Changelog: https://github.com/tr4nt0r/python-xbox/releases/tag/v0.2.0
---
 pkgs/development/python-modules/python-xbox/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-xbox/default.nix b/pkgs/development/python-modules/python-xbox/default.nix
index 0a4a40115ea8..1943f8c83c40 100644
--- a/pkgs/development/python-modules/python-xbox/default.nix
+++ b/pkgs/development/python-modules/python-xbox/default.nix
@@ -1,6 +1,6 @@
 {
   buildPythonPackage,
-  ecdsa,
+  cryptography,
   fetchFromGitHub,
   freezegun,
   hatch-regex-commit,
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "python-xbox";
-  version = "0.1.3";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tr4nt0r";
     repo = "python-xbox";
     tag = "v${version}";
-    hash = "sha256-qSVUAjstTPIxpqF0eE4HhwvUf/Q9rD+pqw9CQUkF6ug=";
+    hash = "sha256-5sYN7w/cemZPMt8awsoaUPo845oXiiUsIfl8GG85Umw=";
   };
 
   build-system = [
@@ -37,7 +37,7 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    ecdsa
+    cryptography
     httpx
     ms-cv
     pydantic
