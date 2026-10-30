From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asyncssh: 2.24.0 -> 2.24.1
Date: Fri, 30 Oct 2026 11:14:31 +0000
Message-ID: <580933.patch.13cf4476ae09@nixpkgs.nixlore.dev>
In-Reply-To: <580933@nixpkgs.nixlore.dev>
References: <580933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580933/commits/13cf4476ae097c93141dec7f6a81f609310e394c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ronf/asyncssh/blob/v2.24.1/docs/changes.rst
---
 pkgs/development/python-modules/asyncssh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asyncssh/default.nix b/pkgs/development/python-modules/asyncssh/default.nix
index 6c4f61c44ccf..b2f52026e404 100644
--- a/pkgs/development/python-modules/asyncssh/default.nix
+++ b/pkgs/development/python-modules/asyncssh/default.nix
@@ -22,12 +22,12 @@
 
 buildPythonPackage rec {
   pname = "asyncssh";
-  version = "2.24.0";
+  version = "2.24.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-QGTFkOWc4ujYKi9m018xINdlgotN9ePb+we0qMJGhsk=";
+    hash = "sha256-78026bNfeYc1NbBkRKfJsKPGHZcIGyCMf90/2KQPHso=";
   };
 
   build-system = [ setuptools ];
