From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.slip10: 1.0.1 -> 1.1.0
Date: Sun, 08 Feb 2026 08:33:35 +0000
Message-ID: <488248.patch.830dc0473859@nixpkgs.nixlore.dev>
In-Reply-To: <488248@nixpkgs.nixlore.dev>
References: <488248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488248/commits/830dc0473859e3336cc57d9fb8597f977f0db621
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slip10/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/slip10/default.nix b/pkgs/development/python-modules/slip10/default.nix
index 7c6d61511702..556919bfc9fb 100644
--- a/pkgs/development/python-modules/slip10/default.nix
+++ b/pkgs/development/python-modules/slip10/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "slip10";
-  version = "1.0.1";
+  version = "1.1.0";
   pyproject = true;
 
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
