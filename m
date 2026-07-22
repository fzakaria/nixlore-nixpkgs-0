From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyflipper: 0.21 -> 0.22
Date: Wed, 22 Jul 2026 19:11:27 +0000
Message-ID: <544652.patch.9d913ca8663d@nixpkgs.nixlore.dev>
In-Reply-To: <544652@nixpkgs.nixlore.dev>
References: <544652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544652/commits/9d913ca8663d4408804e5a4279c1e3cdbffa05c8
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyflipper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyflipper/default.nix b/pkgs/development/python-modules/pyflipper/default.nix
index 113ebc4d7b5b..69025a821f32 100644
--- a/pkgs/development/python-modules/pyflipper/default.nix
+++ b/pkgs/development/python-modules/pyflipper/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyflipper";
-  version = "0.21";
+  version = "0.22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wh00hw";
     repo = "pyFlipper";
     tag = "v${version}";
-    hash = "sha256-IMd9RzGblfsyDH4TC+ip5a2zx4gzXbzjIaWMldEy5xk=";
+    hash = "sha256-dLJxhbWKBRL6MGGXPfgY2cKS/IwxCMM7y73Iak+Sdo0=";
   };
 
   build-system = [ setuptools ];
