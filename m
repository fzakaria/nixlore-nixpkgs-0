From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-unordered: 0.6.1 -> 0.7.0
Date: Mon, 17 Nov 2025 06:55:43 +0000
Message-ID: <462495.patch.858782eec164@nixpkgs.nixlore.dev>
In-Reply-To: <462495@nixpkgs.nixlore.dev>
References: <462495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462495/commits/858782eec1646483e1d314e3cc4376207e7ef689
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/utapyngo/pytest-unordered/compare/v0.6.1...v0.7.0

Changelog: https://github.com/utapyngo/pytest-unordered/blob/v0.7.0/CHANGELOG.md
---
 .../development/python-modules/pytest-unordered/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-unordered/default.nix b/pkgs/development/python-modules/pytest-unordered/default.nix
index dc5aacf40ce2..d0d85ef14cd0 100644
--- a/pkgs/development/python-modules/pytest-unordered/default.nix
+++ b/pkgs/development/python-modules/pytest-unordered/default.nix
@@ -3,21 +3,20 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  mock,
   pytest,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pytest-unordered";
-  version = "0.6.1";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "utapyngo";
     repo = "pytest-unordered";
     tag = "v${version}";
-    hash = "sha256-nANsX28+G8jcSe8X0dB6Tu3HYHd9ebGkh1AUx8Xq8HM=";
+    hash = "sha256-JmP2zStxIt+u7sgfRKlnBwM5q5R0GfXtiE7ZgHKtg94=";
   };
 
   build-system = [ setuptools ];
@@ -25,7 +24,6 @@ buildPythonPackage rec {
   buildInputs = [ pytest ];
 
   nativeCheckInputs = [
-    mock
     pytestCheckHook
   ];
 
