From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spinev-ble: 0.5.0 -> 0.7.0
Date: Thu, 19 Nov 2026 00:44:24 +0000
Message-ID: <590180.patch.df54ae8d8ce0@nixpkgs.nixlore.dev>
In-Reply-To: <590180@nixpkgs.nixlore.dev>
References: <590180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590180/commits/df54ae8d8ce04de623c8a85a5ee646b6d0ee2321
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spinev-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spinev-ble/default.nix b/pkgs/development/python-modules/spinev-ble/default.nix
index 8b904d06e884..f88e425e1a7a 100644
--- a/pkgs/development/python-modules/spinev-ble/default.nix
+++ b/pkgs/development/python-modules/spinev-ble/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "spinev-ble";
-  version = "0.5.0";
+  version = "0.7.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Dr-Blank";
     repo = "spinev-ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xQtSoFN5jktW5M+ZIwdRQCcHe4ocLH4YiSogviz4v1E=";
+    hash = "sha256-qHvM82AXY0zqZ53fbb2ZITeoqmhs3z8+D2jHDPGyg+w=";
   };
 
   build-system = [ hatchling ];
