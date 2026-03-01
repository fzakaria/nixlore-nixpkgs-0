From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.universal-pathlib: 0.3.8 -> 0.3.10
Date: Sun, 01 Mar 2026 23:54:58 +0000
Message-ID: <495653.patch.b8ef598b5558@nixpkgs.nixlore.dev>
In-Reply-To: <495653@nixpkgs.nixlore.dev>
References: <495653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495653/commits/b8ef598b555803aa56e3ad3fc1604c4bfdec50c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/universal-pathlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/universal-pathlib/default.nix b/pkgs/development/python-modules/universal-pathlib/default.nix
index ddcc59e9f0eb..7277ccfc1cfc 100644
--- a/pkgs/development/python-modules/universal-pathlib/default.nix
+++ b/pkgs/development/python-modules/universal-pathlib/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "universal-pathlib";
-  version = "0.3.8";
+  version = "0.3.10";
   pyproject = true;
 
   src = fetchPypi {
     pname = "universal_pathlib";
     inherit version;
-    hash = "sha256-6tK2W8o99uEcO3yzb8mEY0C8PC2071cTFVAmBCKwo+g=";
+    hash = "sha256-RIfLyQcwpIz7ZPgR2Z4UtvrtbXOEIM1fk/WfSOaTC/s=";
   };
 
   build-system = [
