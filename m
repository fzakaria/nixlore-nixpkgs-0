From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inkbird-ble: 1.5.2 -> 1.7.1
Date: Wed, 02 Sep 2026 00:07:14 +0000
Message-ID: <558948.patch.d022bd12f7af@nixpkgs.nixlore.dev>
In-Reply-To: <558948@nixpkgs.nixlore.dev>
References: <558948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558948/commits/d022bd12f7afdcaf51cc9da618779778902fdc6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inkbird-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/inkbird-ble/default.nix b/pkgs/development/python-modules/inkbird-ble/default.nix
index 94b2d814951c..1719153d3293 100644
--- a/pkgs/development/python-modules/inkbird-ble/default.nix
+++ b/pkgs/development/python-modules/inkbird-ble/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "inkbird-ble";
-  version = "1.5.2";
+  version = "1.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "inkbird-ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I07HIbrYXTlaP4TSfyZmEhj1HAjus05JEiPD9UxRatc=";
+    hash = "sha256-suoxPOXMA3sB94gzBB6tkrPDtp6xhVNJDA4PpCSuAFA=";
   };
 
   build-system = [ poetry-core ];
