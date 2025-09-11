From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf: 32.0 -> 32.1
Date: Thu, 11 Sep 2025 20:45:42 +0000
Message-ID: <442183.patch.e2daad4d9da8@nixpkgs.nixlore.dev>
In-Reply-To: <442183@nixpkgs.nixlore.dev>
References: <442183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442183/commits/e2daad4d9da87f6a838e76ce65040b1ffabb1993
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/protocolbuffers/protobuf/compare/v32.0...v32.1

Changelog:
https://github.com/protocolbuffers/protobuf/releases/tag/v32.1
---
 pkgs/development/libraries/protobuf/32.nix     | 4 ++--
 pkgs/development/python-modules/protobuf/6.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/32.nix b/pkgs/development/libraries/protobuf/32.nix
index 6e01d419168e..5f0db67dad9c 100644
--- a/pkgs/development/libraries/protobuf/32.nix
+++ b/pkgs/development/libraries/protobuf/32.nix
@@ -2,8 +2,8 @@
 
 callPackage ./generic.nix (
   {
-    version = "32.0";
-    hash = "sha256-kiA0P6ZU0i9vxpNjlusyMsFkvDb5DkoiH6FwE/q8FMI=";
+    version = "32.1";
+    hash = "sha256-wfu1MyCycGpxFB++eicA0F41j886/Y52I/4+ciRUg2o=";
   }
   // args
 )
diff --git a/pkgs/development/python-modules/protobuf/6.nix b/pkgs/development/python-modules/protobuf/6.nix
index 500cfc010348..88b571b65a3b 100644
--- a/pkgs/development/python-modules/protobuf/6.nix
+++ b/pkgs/development/python-modules/protobuf/6.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "protobuf";
-  version = "6.32.0";
+  version = "6.32.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-qBQ5BJEnBn/EnsHTbiXG7h0aK3vpMGdfkZJY0DwE59I=";
+    hash = "sha256-7iRp5KAhR0q5uq/qbNBw5b8nx9KUM1BN3qGk7lhQ9o0=";
   };
 
   build-system = [ setuptools ];
