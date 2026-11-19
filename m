From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.standardwebhooks: 1.1.0 -> 1.3.0
Date: Thu, 19 Nov 2026 16:20:59 +0000
Message-ID: <590513.patch.157582b1ab70@nixpkgs.nixlore.dev>
In-Reply-To: <590513@nixpkgs.nixlore.dev>
References: <590513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590513/commits/157582b1ab708bbbcb370e92a2c9b4c767f71c5b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/standardwebhooks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/standardwebhooks/default.nix b/pkgs/development/python-modules/standardwebhooks/default.nix
index 7107b34e853c..c1648af6b134 100644
--- a/pkgs/development/python-modules/standardwebhooks/default.nix
+++ b/pkgs/development/python-modules/standardwebhooks/default.nix
@@ -13,12 +13,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "standardwebhooks";
-  version = "1.1.0";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-5ctm4hpjVuu5N1rrV/E0hYMyMBWAjUdafBuqpLcYBoo=";
+    hash = "sha256-7gcdRU8dNJgCZ41JkP3r1sLWKb4RvilPVhNDttsgBgg=";
   };
 
   build-system = [ hatchling ];
