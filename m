From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyring-buffer: 1.0.1 -> 1.0.2
Date: Tue, 07 Oct 2025 14:14:18 +0000
Message-ID: <449521.patch.da5c1ac573ea@nixpkgs.nixlore.dev>
In-Reply-To: <449521@nixpkgs.nixlore.dev>
References: <449521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449521/commits/da5c1ac573ea3e77a4871685e9258f617a5d8bdf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyring-buffer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyring-buffer/default.nix b/pkgs/development/python-modules/pyring-buffer/default.nix
index c2200b9f1c1d..5b8b178b03ba 100644
--- a/pkgs/development/python-modules/pyring-buffer/default.nix
+++ b/pkgs/development/python-modules/pyring-buffer/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyring-buffer";
-  version = "1.0.1";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rhasspy";
     repo = "pyring-buffer";
     tag = "v${version}";
-    hash = "sha256-s0iIcY2cwTbOMrpw14uAYfeAl/MOJTLfZbJr+tmTM6U=";
+    hash = "sha256-YBkBuptoOc3d746WkqoCHOr0LuG+QlORt/z1oqSf+AA=";
   };
 
   nativeBuildInputs = [ setuptools ];
