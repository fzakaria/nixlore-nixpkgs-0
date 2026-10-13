From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.botocore-stubs: 1.43.67 -> 1.43.112
Date: Tue, 13 Oct 2026 06:41:15 +0000
Message-ID: <573508.patch.c8715c110ccf@nixpkgs.nixlore.dev>
In-Reply-To: <573508@nixpkgs.nixlore.dev>
References: <573508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573508/commits/c8715c110ccf2cbfc706bcb37ee5f1ecf6f911a3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botocore-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/botocore-stubs/default.nix b/pkgs/development/python-modules/botocore-stubs/default.nix
index 684bb244579b..3cc071a8abf9 100644
--- a/pkgs/development/python-modules/botocore-stubs/default.nix
+++ b/pkgs/development/python-modules/botocore-stubs/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "botocore-stubs";
-  version = "1.43.67";
+  version = "1.43.112";
   pyproject = true;
 
   src = fetchPypi {
     pname = "botocore_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-hT50AUofVXBVxP+uX7ONfGXHwFIOGqs2bKxB1UKPQZ0=";
+    hash = "sha256-7aYxXxl2k5r/G5u4vt2I7Mi66aFVGmKyMFDodqQjfdE=";
   };
 
   build-system = [ setuptools ];
