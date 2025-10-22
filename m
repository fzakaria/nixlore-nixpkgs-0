From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] python3.pkgs.dawg-python: no with lib; in meta
Date: Wed, 22 Oct 2025 08:57:03 +0000
Message-ID: <454488.patch.a4d32962431e@nixpkgs.nixlore.dev>
In-Reply-To: <454488@nixpkgs.nixlore.dev>
References: <454488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454488/commits/a4d32962431ec03798e0c6c075313152b4c3e678
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dawg-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dawg-python/default.nix b/pkgs/development/python-modules/dawg-python/default.nix
index 997600122d01..eab79418b8b5 100644
--- a/pkgs/development/python-modules/dawg-python/default.nix
+++ b/pkgs/development/python-modules/dawg-python/default.nix
@@ -17,10 +17,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "dawg_python" ];
 
-  meta = with lib; {
+  meta = {
     description = "Pure Python reader for DAWGs created by dawgdic C++ library or DAWG Python extension";
     homepage = "https://github.com/pytries/DAWG-Python";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
