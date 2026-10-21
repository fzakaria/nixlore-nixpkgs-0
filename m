From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ratarmount: use setuptools_80
Date: Wed, 21 Oct 2026 12:37:04 +0000
Message-ID: <576818.patch.e26a5dddfae5@nixpkgs.nixlore.dev>
In-Reply-To: <576818@nixpkgs.nixlore.dev>
References: <576818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576818/commits/e26a5dddfae50b6b41877f2172fc7a520d43f835
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ratarmount/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ratarmount/default.nix b/pkgs/development/python-modules/ratarmount/default.nix
index 4a69d2b1aa07..9dccf4adc5c1 100644
--- a/pkgs/development/python-modules/ratarmount/default.nix
+++ b/pkgs/development/python-modules/ratarmount/default.nix
@@ -10,7 +10,7 @@
   rapidgzip,
   rarfile,
   ratarmountcore,
-  setuptools,
+  setuptools_80,
 }:
 
 buildPythonPackage rec {
@@ -25,7 +25,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [ "python-xz" ];
 
-  build-system = [ setuptools ];
+  build-system = [ setuptools_80 ];
 
   dependencies = [
     indexed-gzip
