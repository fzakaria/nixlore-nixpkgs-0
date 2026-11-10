From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asndb: 1.1.0 -> 1.1.1
Date: Tue, 10 Nov 2026 23:50:21 +0000
Message-ID: <586480.patch.70c4c9581233@nixpkgs.nixlore.dev>
In-Reply-To: <586480@nixpkgs.nixlore.dev>
References: <586480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586480/commits/70c4c958123319ba8bf1943712002af24a806e9e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asndb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asndb/default.nix b/pkgs/development/python-modules/asndb/default.nix
index 6339734fc597..47d8cde7718c 100644
--- a/pkgs/development/python-modules/asndb/default.nix
+++ b/pkgs/development/python-modules/asndb/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "asndb";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-Q1qXQepm1ouBfJwQVHKfiMPV66lLlsqZGxWa1Asj0Mo=";
+    hash = "sha256-knLdKdZJzlxfX8xshDgkiBINj3VxZWgByNlw56/CoDo=";
   };
 
   build-system = [ setuptools ];
