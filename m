From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python3Packages.adbc-driver-postgresql: 1.12.0 -> 1.13.0
Date: Wed, 04 Nov 2026 01:48:35 +0000
Message-ID: <582952.patch.cfdff6b88446@nixpkgs.nixlore.dev>
In-Reply-To: <582952@nixpkgs.nixlore.dev>
References: <582952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582952/commits/cfdff6b8844691c23b777a292af5df06d7e90054
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/adbc-driver-postgresql/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adbc-driver-postgresql/default.nix b/pkgs/development/python-modules/adbc-driver-postgresql/default.nix
index adb2dbf1f4be..eadbf2f9ea66 100644
--- a/pkgs/development/python-modules/adbc-driver-postgresql/default.nix
+++ b/pkgs/development/python-modules/adbc-driver-postgresql/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "adbc-driver-postgresql";
-  version = "1.12.0";
+  version = "1.13.0";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchPypi {
     pname = "adbc_driver_postgresql";
     inherit (finalAttrs) version;
-    hash = "sha256-dmoAJTG7mbaR0rkufZKN6iHCTqVnwDpu4e22H+lbkYc=";
+    hash = "sha256-7Ou/MuSEHUh0IpYUyY99z2DsZXiCZB1ssgzVSyp0I78=";
   };
 
   build-system = [
