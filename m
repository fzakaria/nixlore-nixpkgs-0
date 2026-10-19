From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyvo: add writableTmpDirAsHomeHook
Date: Mon, 19 Oct 2026 22:19:44 +0000
Message-ID: <576143.patch.53635ba864a3@nixpkgs.nixlore.dev>
In-Reply-To: <576143@nixpkgs.nixlore.dev>
References: <576143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576143/commits/53635ba864a327d49b7b4e68eb5aaccbce355603
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvo/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyvo/default.nix b/pkgs/development/python-modules/pyvo/default.nix
index 6b7240111ec9..323c112e0073 100644
--- a/pkgs/development/python-modules/pyvo/default.nix
+++ b/pkgs/development/python-modules/pyvo/default.nix
@@ -10,6 +10,7 @@
   requests-mock,
   setuptools,
   setuptools-scm,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -37,6 +38,7 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
     pytest-astropy
     requests-mock
+    writableTmpDirAsHomeHook
   ];
 
   pytestFlags = [
