From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydash: 8.0.1 -> 8.0.5
Date: Sun, 07 Sep 2025 04:54:07 +0000
Message-ID: <440823.patch.056b80492411@nixpkgs.nixlore.dev>
In-Reply-To: <440823@nixpkgs.nixlore.dev>
References: <440823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440823/commits/056b804924112e56243712ccd2dc97fcd168cf3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydash/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydash/default.nix b/pkgs/development/python-modules/pydash/default.nix
index 57600d4fa5b7..9ebf69ddc33c 100644
--- a/pkgs/development/python-modules/pydash/default.nix
+++ b/pkgs/development/python-modules/pydash/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "pydash";
-  version = "8.0.1";
+  version = "8.0.5";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "dgilland";
     repo = "pydash";
     tag = "v${version}";
-    hash = "sha256-4zNljz0U/iQd2DMC43qkdOY/mwtPlizgLmoaB7BVmxw=";
+    hash = "sha256-u8vLE0kjsnV2HNt3N3kmnaabgQzW3FcH4qxycNdv1Ls=";
   };
 
   build-system = [ setuptools ];
