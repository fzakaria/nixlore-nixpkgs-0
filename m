From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mkdocs-simple-blog: fix build
Date: Thu, 19 Mar 2026 21:28:05 +0000
Message-ID: <501425.patch.a1625b4d5010@nixpkgs.nixlore.dev>
In-Reply-To: <501425@nixpkgs.nixlore.dev>
References: <501425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501425/commits/a1625b4d50104f2a2a641daea8ce2a9e4e7ebfc6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/mkdocs-simple-blog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
index 35331433d83d..b631b1f365a4 100644
--- a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
+++ b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   mkdocs,
-  setuptools,
+  poetry-core,
 }:
 buildPythonPackage rec {
   pname = "mkdocs-simple-blog";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     hash = "sha256-1RzorEsGXA8mRzMSS9S5vbPqJXK0vPMlRixo+Yrq27U=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ poetry-core ];
 
   dependencies = [
     mkdocs
