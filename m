From: "Sachin Sankar" <mail.sachinsankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tinydb: 4.8.2 -> 4.9.0
Date: Sun, 04 Oct 2026 10:33:33 +0000
Message-ID: <570120.patch.b1ad6a4853da@nixpkgs.nixlore.dev>
In-Reply-To: <570120@nixpkgs.nixlore.dev>
References: <570120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570120/commits/b1ad6a4853da6514ba2fe33f0ae46546e4487b5f
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinydb/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tinydb/default.nix b/pkgs/development/python-modules/tinydb/default.nix
index ffaa2941d320..172839c5c977 100644
--- a/pkgs/development/python-modules/tinydb/default.nix
+++ b/pkgs/development/python-modules/tinydb/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  hatchling,
   pytestCheckHook,
   pytest-cov-stub,
   pyyaml,
@@ -10,18 +10,18 @@
 
 buildPythonPackage rec {
   pname = "tinydb";
-  version = "4.8.2";
+  version = "4.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "msiemens";
     repo = "tinydb";
     tag = "v${version}";
-    hash = "sha256-N/45XB7ZuZiq25v6DQx4K9NRVnBbUHPeiKKbxQ9YB3E=";
+    hash = "sha256-7YKqbBf+WrSVDZdPb6dT/22f5uggXy8uQ3lkxvWD5AI=";
   };
 
   build-system = [
-    poetry-core
+    hatchling
   ];
 
   nativeCheckInputs = [
