From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libtfr: 2.1.9 -> 2.1.10
Date: Fri, 24 Jul 2026 23:39:54 +0000
Message-ID: <545435.patch.112a1f05fae4@nixpkgs.nixlore.dev>
In-Reply-To: <545435@nixpkgs.nixlore.dev>
References: <545435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545435/commits/112a1f05fae4b328a9880806ff6e79b7d9ee10ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libtfr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libtfr/default.nix b/pkgs/development/python-modules/libtfr/default.nix
index cbc89c8da6e0..abc90968f1d3 100644
--- a/pkgs/development/python-modules/libtfr/default.nix
+++ b/pkgs/development/python-modules/libtfr/default.nix
@@ -19,12 +19,12 @@
 }:
 buildPythonPackage rec {
   pname = "libtfr";
-  version = "2.1.9";
+  version = "2.1.10";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-GxRjkQ6ng2wNONRit8ZsCwWsVlXy//7taeU6np/5aU0=";
+    hash = "sha256-3iW9LevxZwzxxFmXoIayVA/zJPzq6i7jMFwVfZLttDY=";
   };
 
   nativeBuildInputs = [
