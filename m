From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python3Packages.slip10: 1.0.1 -> 1.1.0
Date: Mon, 09 Feb 2026 10:42:05 +0000
Message-ID: <488690.patch.3bfaf7cb91b4@nixpkgs.nixlore.dev>
In-Reply-To: <488690@nixpkgs.nixlore.dev>
References: <488690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488690/commits/3bfaf7cb91b46e6bc1394ac014643e73f5bcd4c1
X-GitHub-Login: felix-hedenstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 830dc0473859e3336cc57d9fb8597f977f0db621)
---
 pkgs/development/python-modules/slip10/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/slip10/default.nix b/pkgs/development/python-modules/slip10/default.nix
index 1c9a9ec4b9e3..556919bfc9fb 100644
--- a/pkgs/development/python-modules/slip10/default.nix
+++ b/pkgs/development/python-modules/slip10/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "slip10";
-  version = "1.0.1";
-  format = "pyproject";
+  version = "1.1.0";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ArNQrlV7WReRQosXVR+V16xX6SEfN969yBTJC0oSOlQ=";
+    hash = "sha256-0kjT3ybxI/CEdDOcRfDyZCVPdK6aVlcjSh1euR8MTVQ=";
   };
 
   build-system = [ poetry-core ];
@@ -23,7 +23,6 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     base58
     cryptography
-    ecdsa
   ];
 
   pythonImportsCheck = [ "slip10" ];
