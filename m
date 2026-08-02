From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.adbc-driver-sqlite: 1.11.0 -> 1.12.0
Date: Sun, 02 Aug 2026 19:13:12 +0000
Message-ID: <548518.patch.35ecc35a0e81@nixpkgs.nixlore.dev>
In-Reply-To: <548518@nixpkgs.nixlore.dev>
References: <548518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548518/commits/35ecc35a0e81a2f47142aace3f2eff650bd2094a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/adbc-driver-sqlite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adbc-driver-sqlite/default.nix b/pkgs/development/python-modules/adbc-driver-sqlite/default.nix
index 00816f444912..2ff8a655d5f8 100644
--- a/pkgs/development/python-modules/adbc-driver-sqlite/default.nix
+++ b/pkgs/development/python-modules/adbc-driver-sqlite/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "adbc-driver-sqlite";
-  version = "1.11.0";
+  version = "1.12.0";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchPypi {
     pname = "adbc_driver_sqlite";
     inherit (finalAttrs) version;
-    hash = "sha256-pMa0liYQ981nzXVMQt104YosEfq+7JSIxVAdc65i3GI=";
+    hash = "sha256-GEZqLwwU+UywsXgYFXzBTta5Ou8KSO9kjelF6brBVA0=";
   };
 
   build-system = [
