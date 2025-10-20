From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ratarmount: 1.1.2 -> 1.2.1
Date: Mon, 20 Oct 2025 03:10:08 +0000
Message-ID: <453694.patch.7732cfa76222@nixpkgs.nixlore.dev>
In-Reply-To: <453694@nixpkgs.nixlore.dev>
References: <453694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453694/commits/7732cfa76222708984f8978d6d59a6d22163264b
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ratarmount/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ratarmount/default.nix b/pkgs/development/python-modules/ratarmount/default.nix
index cb4d43ba8153..a49c146a0bf4 100644
--- a/pkgs/development/python-modules/ratarmount/default.nix
+++ b/pkgs/development/python-modules/ratarmount/default.nix
@@ -2,10 +2,10 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  fusepy,
   indexed-gzip,
   indexed-zstd,
   libarchive-c,
+  mfusepy,
   python-xz,
   pythonOlder,
   rapidgzip,
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "ratarmount";
-  version = "1.1.2";
+  version = "1.2.1";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-XiwtmZ7HGZwjJJrUD3TOP3o19RBwB/Yu09xdwK13+hk=";
+    hash = "sha256-KL4vG5R3uk0NjXXdvCRo/JBpcNNvSUC9ky0aUYGOBqA=";
   };
 
   pythonRelaxDeps = [ "python-xz" ];
@@ -31,10 +31,10 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    fusepy
     indexed-gzip
     indexed-zstd
     libarchive-c
+    mfusepy
     python-xz
     rapidgzip
     rarfile
