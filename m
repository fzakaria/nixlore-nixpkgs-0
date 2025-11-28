From: "davisclarke" <daviscclarke@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update python-certifi: 2025.07.14 -> 2025.11.12
Date: Fri, 28 Nov 2025 22:48:03 +0000
Message-ID: <466085.patch.a7826ed01b58@nixpkgs.nixlore.dev>
In-Reply-To: <466085@nixpkgs.nixlore.dev>
References: <466085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466085/commits/a7826ed01b5808d9b0fca75f6f0c7611f9ebc72e
X-GitHub-Login: julia-is-online
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 pkgs/development/python-modules/certifi/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/certifi/default.nix b/pkgs/development/python-modules/certifi/default.nix
index 30ffb8552e6c..fd8db993785c 100644
--- a/pkgs/development/python-modules/certifi/default.nix
+++ b/pkgs/development/python-modules/certifi/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   cacert,
-  pythonOlder,
   fetchFromGitHub,
   setuptools,
   pytestCheckHook,
@@ -10,16 +9,14 @@
 
 buildPythonPackage rec {
   pname = "certifi";
-  version = "2025.07.14";
+  version = "2025.11.12";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "certifi";
     repo = "python-certifi";
-    rev = version;
-    hash = "sha256-TSqBca42i7i59ERTrnPN0fLdLWToYMCq5cfFFsgZm5U=";
+    tag = version;
+    hash = "sha256-Z3SzL5IMfyb4zK6uxaNosrZfMs32cle5ATDPJI+6uEY=";
   };
 
   patches = [
