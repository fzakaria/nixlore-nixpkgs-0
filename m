From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-sonic: 1.1.2 -> 1.2.0
Date: Sun, 25 Oct 2026 12:02:45 +0000
Message-ID: <578772.patch.bd721192b3a2@nixpkgs.nixlore.dev>
In-Reply-To: <578772@nixpkgs.nixlore.dev>
References: <578772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578772/commits/bd721192b3a27e5d6ae299f9916cc736690d26fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-sonic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-sonic/default.nix b/pkgs/development/python-modules/py-sonic/default.nix
index 2fcac4060586..57e50f48106f 100644
--- a/pkgs/development/python-modules/py-sonic/default.nix
+++ b/pkgs/development/python-modules/py-sonic/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "py-sonic";
-  version = "1.1.2";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "py_sonic";
     inherit (finalAttrs) version;
-    hash = "sha256-WzygTPYcqqifF2K21DfMw4bjALVglGS3MOijYXwb0dk=";
+    hash = "sha256-3POR5A4viyQxVqdLzYIJ75sqKUgyKbpAA0g8K5t2rXg=";
   };
 
   build-system = [ setuptools ];
