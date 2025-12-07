From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-machineid: 0.8.1 -> 1.0.0
Date: Sun, 07 Dec 2025 21:34:48 +0000
Message-ID: <468797.patch.5c57e04f6dde@nixpkgs.nixlore.dev>
In-Reply-To: <468797@nixpkgs.nixlore.dev>
References: <468797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468797/commits/5c57e04f6ddeb01b88c623a842895f5c7cf82159
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-machineid/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/py-machineid/default.nix b/pkgs/development/python-modules/py-machineid/default.nix
index f4d72af682c7..5595a19f22ec 100644
--- a/pkgs/development/python-modules/py-machineid/default.nix
+++ b/pkgs/development/python-modules/py-machineid/default.nix
@@ -7,12 +7,13 @@
 
 buildPythonPackage rec {
   pname = "py-machineid";
-  version = "0.8.1";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-5QQWIhI1yHR1nhnLZOhJne8Sr8K9/9N3v9aPR395ncg=";
+    pname = "py_machineid";
+    inherit version;
+    hash = "sha256-ipAqAProxtZDP0Y2l8IdxM6YxuVaLgU1wCczGaywBHo=";
   };
 
   build-system = [ setuptools ];
