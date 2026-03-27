From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.autodocsumm: 0.2.14 -> 0.2.15
Date: Fri, 27 Mar 2026 12:35:34 +0000
Message-ID: <504084.patch.fd3864d82f5e@nixpkgs.nixlore.dev>
In-Reply-To: <504084@nixpkgs.nixlore.dev>
References: <504084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504084/commits/fd3864d82f5e3cd025f79d29a148f0ded3cd36de
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/autodocsumm/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/autodocsumm/default.nix b/pkgs/development/python-modules/autodocsumm/default.nix
index a2cc266e2634..c787a35de7f2 100644
--- a/pkgs/development/python-modules/autodocsumm/default.nix
+++ b/pkgs/development/python-modules/autodocsumm/default.nix
@@ -8,13 +8,13 @@
 }:
 buildPythonPackage rec {
   pname = "autodocsumm";
-  version = "0.2.14";
+  version = "0.2.15";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "autodocsumm";
-    hash = "sha256-KDmp1PrMPE7M0wbAhpVUCREEK0bur83DID5tC6tAvHc=";
+    hash = "sha256-6vQx56WjnkGiFTERc8i5XoOFkFnfHM87ecZL89VYKzw=";
   };
 
   build-system = [ setuptools ];
@@ -31,7 +31,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/Chilipp/autodocsumm";
     license = lib.licenses.asl20;
     maintainers = [ ];
-    # https://github.com/Chilipp/autodocsumm/issues/108
-    broken = lib.versionAtLeast sphinx.version "9.0";
   };
 }
