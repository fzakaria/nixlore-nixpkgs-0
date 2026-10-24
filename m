From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyinstaller-hooks-contrib: 2026.8 -> 2026.11
Date: Sat, 24 Oct 2026 05:28:05 +0000
Message-ID: <578175.patch.e51bcc24ed34@nixpkgs.nixlore.dev>
In-Reply-To: <578175@nixpkgs.nixlore.dev>
References: <578175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578175/commits/e51bcc24ed349b78bc8b186af90649e9735dcb36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyinstaller-hooks-contrib/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix b/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix
index 71160ccf7a7f..d826a775e0e7 100644
--- a/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix
+++ b/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "pyinstaller-hooks-contrib";
-  version = "2026.8";
+  version = "2026.11";
 
   pyproject = true;
 
   src = fetchPypi {
     pname = "pyinstaller_hooks_contrib";
     inherit version;
-    hash = "sha256-TYJXhq16m328xS1hJ0ijRWL+JzRhvP2I9NVJxZS7+Pk=";
+    hash = "sha256-9+lfb8zIpxIEZPs80ryq2OiQCWZSkM7bHnIjH8AxTeg=";
   };
 
   build-system = [ setuptools ];
