From: =?utf-8?q?Martin_Ha=CC=88cker?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.condense-json: 0.1.3 -> 1.1
Date: Tue, 11 Aug 2026 19:50:12 +0000
Message-ID: <551593.patch.0f0805a2451c@nixpkgs.nixlore.dev>
In-Reply-To: <551593@nixpkgs.nixlore.dev>
References: <551593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551593/commits/0f0805a2451cae73806818d29a67f709e59f98af
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/condense-json/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/condense-json/default.nix b/pkgs/development/python-modules/condense-json/default.nix
index 3c81a79b3cf5..186f60d7aadc 100644
--- a/pkgs/development/python-modules/condense-json/default.nix
+++ b/pkgs/development/python-modules/condense-json/default.nix
@@ -4,17 +4,18 @@
   fetchFromGitHub,
   setuptools,
   pytestCheckHook,
+  hypothesis,
 }:
 buildPythonPackage rec {
   pname = "condense-json";
-  version = "0.1.3";
+  version = "1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "simonw";
     repo = "condense-json";
     tag = version;
-    hash = "sha256-vMh6GLWqae0Ave3FmrGQuVCgFzYMGCIe76mGNDMrBdU=";
+    hash = "sha256-IBYjDFhbQlZ/17nTo5FvJM7aeadKS5dW7J8IGy4956M=";
   };
 
   build-system = [
@@ -23,6 +24,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    hypothesis
   ];
 
   pythonImportsCheck = [ "condense_json" ];
