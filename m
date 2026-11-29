From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.universal-pathlib: 0.3.10 -> 0.3.11
Date: Sun, 29 Nov 2026 18:05:21 +0000
Message-ID: <595157.patch.a309a8d55833@nixpkgs.nixlore.dev>
In-Reply-To: <595157@nixpkgs.nixlore.dev>
References: <595157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595157/commits/a309a8d55833f88df12d465b57a546d650f8bd6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/universal-pathlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/universal-pathlib/default.nix b/pkgs/development/python-modules/universal-pathlib/default.nix
index 7277ccfc1cfc..d3491bd1536c 100644
--- a/pkgs/development/python-modules/universal-pathlib/default.nix
+++ b/pkgs/development/python-modules/universal-pathlib/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "universal-pathlib";
-  version = "0.3.10";
+  version = "0.3.11";
   pyproject = true;
 
   src = fetchPypi {
     pname = "universal_pathlib";
     inherit version;
-    hash = "sha256-RIfLyQcwpIz7ZPgR2Z4UtvrtbXOEIM1fk/WfSOaTC/s=";
+    hash = "sha256-CXw1QllqVePf72+XwMkKBmUoDDeMNcTu7W+JF8iBnrc=";
   };
 
   build-system = [
