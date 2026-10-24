From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.pyqwest: 0.10.0 -> 0.14.0
Date: Sat, 24 Oct 2026 12:49:41 +0000
Message-ID: <578312.patch.1391e9f31317@nixpkgs.nixlore.dev>
In-Reply-To: <578312@nixpkgs.nixlore.dev>
References: <578312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578312/commits/1391e9f31317b73d83406ff73e8fb145dba5d48c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/curioswitch/pyqwest/compare/v0.10.0...v0.14.0

Changelog: https://github.com/curioswitch/pyqwest/releases/tag/v0.14.0
---
 pkgs/development/python-modules/pyqwest/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyqwest/default.nix b/pkgs/development/python-modules/pyqwest/default.nix
index 88e637418a62..d3ba45fca856 100644
--- a/pkgs/development/python-modules/pyqwest/default.nix
+++ b/pkgs/development/python-modules/pyqwest/default.nix
@@ -13,19 +13,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyqwest";
-  version = "0.10.0";
+  version = "0.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "curioswitch";
     repo = "pyqwest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1TngkJkiYYgPiit+jAzFVbBcHzoRCQyODHkVWLnW5dc=";
+    hash = "sha256-9Cqp6+mWAg0CqVPySqRqqy1/NXDHjTtzcZnts1KHoi8=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-ztlUPsqEJz1WB2pXuoUyyhmUWY6MoWI/gErgg+6Fkcg=";
+    hash = "sha256-JS/E56sIH8QvXsJu+eLXu7y4ZkFjn73SGgW04IZlX2w=";
   };
 
   # reqwest' http3 feature refuses to compile without these cfgs, which upstream
