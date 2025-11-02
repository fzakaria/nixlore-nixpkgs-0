From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textual-serve: 1.1.2 -> 1.1.3
Date: Sun, 02 Nov 2025 00:25:39 +0000
Message-ID: <457677.patch.4da82aad39dc@nixpkgs.nixlore.dev>
In-Reply-To: <457677@nixpkgs.nixlore.dev>
References: <457677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457677/commits/4da82aad39dc5dceafb602c71a3c86ddc4dde412
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textual-serve/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textual-serve/default.nix b/pkgs/development/python-modules/textual-serve/default.nix
index 947bb63bdb26..87de708b2192 100644
--- a/pkgs/development/python-modules/textual-serve/default.nix
+++ b/pkgs/development/python-modules/textual-serve/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "textual-serve";
-  version = "1.1.2";
+  version = "1.1.3";
   pyproject = true;
 
   # No tags on GitHub
   src = fetchPypi {
     pname = "textual_serve";
     inherit version;
-    hash = "sha256-DMr5ud+cCNSy16CIfK0yciQ7qH9oGSw2T0vtW2g+S9Q=";
+    hash = "sha256-+PY2ri9f1lG3nZZUc8PpOD01Ic34lvm8KJcJGF2j9oM=";
   };
 
   build-system = [
