From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] protobuf: 35.0 -> 35.1
Date: Sat, 13 Jun 2026 20:28:38 +0000
Message-ID: <531464.patch.f8981908fa01@nixpkgs.nixlore.dev>
In-Reply-To: <531464@nixpkgs.nixlore.dev>
References: <531464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531464/commits/f8981908fa0149134072cb0ede100e51358841be
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/protocolbuffers/protobuf/compare/v35.0...v35.1

Changelog:
https://github.com/protocolbuffers/protobuf/releases/tag/v35.1
---
 pkgs/development/libraries/protobuf/35.nix     | 4 ++--
 pkgs/development/python-modules/protobuf/7.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/35.nix b/pkgs/development/libraries/protobuf/35.nix
index 0dba884f1ecf..c1addeb59840 100644
--- a/pkgs/development/libraries/protobuf/35.nix
+++ b/pkgs/development/libraries/protobuf/35.nix
@@ -2,8 +2,8 @@
 
 callPackage ./generic.nix (
   {
-    version = "35.0";
-    hash = "sha256-J0NA19W44CzgSjKv3A+1An6vDRTDjaWMhDzQGEOtrCk=";
+    version = "35.1";
+    hash = "sha256-nif9xjd+3ASR2pvvSXkzTEWoKi2oKLzV9gMQ3EevBVk=";
   }
   // args
 )
diff --git a/pkgs/development/python-modules/protobuf/7.nix b/pkgs/development/python-modules/protobuf/7.nix
index 3cb696c0110a..c0465363a84f 100644
--- a/pkgs/development/python-modules/protobuf/7.nix
+++ b/pkgs/development/python-modules/protobuf/7.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "protobuf";
-  version = "7.35.0";
+  version = "7.35.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-ou/YRgX0HlWfGIGwkStECZ0KKsm/RrNHSCPxD7OTsOY=";
+    hash = "sha256-zhFaJv4MOaLCmXPZFNMn5RamRVRkSJ/jzR5RobNU+Bo=";
   };
 
   build-system = [ setuptools ];
