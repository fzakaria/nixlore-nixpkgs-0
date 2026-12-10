From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.grpcio-reflection: 1.85.1 -> 1.86.0
Date: Thu, 10 Dec 2026 03:54:47 +0000
Message-ID: <600140.patch.4e29a389c384@nixpkgs.nixlore.dev>
In-Reply-To: <600140@nixpkgs.nixlore.dev>
References: <600140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600140/commits/4e29a389c384f72cd6d5a5454ea6149b780cef21
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210035447.hGLzw93oJi3xCbwiytGktTC6c7A8DcO0mMJ8cvmQlDE@z>

---
 pkgs/development/python-modules/grpcio-reflection/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio-reflection/default.nix b/pkgs/development/python-modules/grpcio-reflection/default.nix
index 5d9431b72ed5..3e20ec97aa7f 100644
--- a/pkgs/development/python-modules/grpcio-reflection/default.nix
+++ b/pkgs/development/python-modules/grpcio-reflection/default.nix
@@ -12,13 +12,13 @@
 # nixpkgs-update: no auto update
 buildPythonPackage rec {
   pname = "grpcio-reflection";
-  version = "1.85.1";
+  version = "1.86.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "grpcio_reflection";
     inherit version;
-    hash = "sha256-oyV/NcyBfjcs/jMLo0EfwMYfI7CalN0tj5EYWVXFUzw=";
+    hash = "sha256-qoje9agiVEzoW8IRKhDhYp/ooLbZiyrPmDFQGgE/rI0=";
   };
 
   build-system = [ setuptools ];
