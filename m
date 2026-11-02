From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlmap: 1.10.10 -> 1.10.11
Date: Mon, 02 Nov 2026 13:10:25 +0000
Message-ID: <582227.patch.f6d657deebfa@nixpkgs.nixlore.dev>
In-Reply-To: <582227@nixpkgs.nixlore.dev>
References: <582227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582227/commits/f6d657deebfadea8faa6d69ca4720d5899f4d810
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlmap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlmap/default.nix b/pkgs/development/python-modules/sqlmap/default.nix
index d86115eee62f..c62bf3ef4d7d 100644
--- a/pkgs/development/python-modules/sqlmap/default.nix
+++ b/pkgs/development/python-modules/sqlmap/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sqlmap";
-  version = "1.10.10";
+  version = "1.10.11";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-nezo6xXkEO4QEU2I0gD1Sjg/VJtWXAFHtkcIGrgF45k=";
+    hash = "sha256-ufTwmnx/wETDWbjfLEwSxWXshwSbfAfToXameSjfKH8=";
   };
 
   postPatch = ''
