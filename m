From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.adbc-driver-sqlite: 1.12.0 -> 1.13.0
Date: Wed, 04 Nov 2026 01:48:38 +0000
Message-ID: <582952.patch.7e42dcd83441@nixpkgs.nixlore.dev>
In-Reply-To: <582952@nixpkgs.nixlore.dev>
References: <582952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582952/commits/7e42dcd834415a0f5efe194823ffbd4fbe575603
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/adbc-driver-sqlite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adbc-driver-sqlite/default.nix b/pkgs/development/python-modules/adbc-driver-sqlite/default.nix
index 2ff8a655d5f8..15728a7f558c 100644
--- a/pkgs/development/python-modules/adbc-driver-sqlite/default.nix
+++ b/pkgs/development/python-modules/adbc-driver-sqlite/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "adbc-driver-sqlite";
-  version = "1.12.0";
+  version = "1.13.0";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchPypi {
     pname = "adbc_driver_sqlite";
     inherit (finalAttrs) version;
-    hash = "sha256-GEZqLwwU+UywsXgYFXzBTta5Ou8KSO9kjelF6brBVA0=";
+    hash = "sha256-bBhqoESe7ZXDYal0EKAseMEGGcTSCdxAcOd+dp+Od5w=";
   };
 
   build-system = [
