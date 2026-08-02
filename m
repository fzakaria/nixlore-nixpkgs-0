From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.adbc-driver-postgresql: 1.11.0 -> 1.12.0
Date: Sun, 02 Aug 2026 19:20:31 +0000
Message-ID: <548521.patch.eb0169fef26a@nixpkgs.nixlore.dev>
In-Reply-To: <548521@nixpkgs.nixlore.dev>
References: <548521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548521/commits/eb0169fef26a668efaa461eecb8c5999e7ed38d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/adbc-driver-postgresql/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adbc-driver-postgresql/default.nix b/pkgs/development/python-modules/adbc-driver-postgresql/default.nix
index 0087c0eb385f..adb2dbf1f4be 100644
--- a/pkgs/development/python-modules/adbc-driver-postgresql/default.nix
+++ b/pkgs/development/python-modules/adbc-driver-postgresql/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "adbc-driver-postgresql";
-  version = "1.11.0";
+  version = "1.12.0";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchPypi {
     pname = "adbc_driver_postgresql";
     inherit (finalAttrs) version;
-    hash = "sha256-9WiLhkiseobYuJNAIxuzaGrF31buldHKC4ddrV1StIo=";
+    hash = "sha256-dmoAJTG7mbaR0rkufZKN6iHCTqVnwDpu4e22H+lbkYc=";
   };
 
   build-system = [
