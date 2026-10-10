From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.samsungtvws: 3.0.5 -> 3.0.6
Date: Sat, 10 Oct 2026 12:12:34 +0000
Message-ID: <572467.patch.40c43e6f8c7f@nixpkgs.nixlore.dev>
In-Reply-To: <572467@nixpkgs.nixlore.dev>
References: <572467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572467/commits/40c43e6f8c7f7852f293a6b55c81ee5c6be4095c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/xchwarze/samsung-tv-ws-api/releases/tag/v3.0.6
---
 pkgs/development/python-modules/samsungtvws/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/samsungtvws/default.nix b/pkgs/development/python-modules/samsungtvws/default.nix
index 25bbd308bcf8..dbe1cf94ba22 100644
--- a/pkgs/development/python-modules/samsungtvws/default.nix
+++ b/pkgs/development/python-modules/samsungtvws/default.nix
@@ -19,6 +19,7 @@
   py3rijndael,
 
   # tests
+  aiointercept,
   aioresponses,
   pytest-asyncio,
   pytestCheckHook,
@@ -26,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "samsungtvws";
-  version = "3.0.5";
+  version = "3.0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xchwarze";
     repo = "samsung-tv-ws-api";
     tag = "v${version}";
-    hash = "sha256-8DDxon6ZGP0dToYxa2ZkvKl+1aFpvS1Zs+w7Hsozwdw=";
+    hash = "sha256-2o0CmMhlCx2yVitfwFXXjNQTrDDRlDcDV1kGv/pJxVo=";
   };
 
   build-system = [ setuptools ];
@@ -55,6 +56,7 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
+    aiointercept
     aioresponses
     pytest-asyncio
     pytestCheckHook
