From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.berkeleydb: 18.1.16 -> 18.1.17
Date: Fri, 30 Oct 2026 11:14:55 +0000
Message-ID: <580935.patch.2d8f2e8ac4f3@nixpkgs.nixlore.dev>
In-Reply-To: <580935@nixpkgs.nixlore.dev>
References: <580935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580935/commits/2d8f2e8ac4f3a0ce73b2fd0f8f1ba3ac07653a43
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/berkeleydb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/berkeleydb/default.nix b/pkgs/development/python-modules/berkeleydb/default.nix
index 0085034736c7..a5b802e1c24e 100644
--- a/pkgs/development/python-modules/berkeleydb/default.nix
+++ b/pkgs/development/python-modules/berkeleydb/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "berkeleydb";
-  version = "18.1.16";
+  version = "18.1.17";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-eCsaEzCPNjdfP0RgI3tzVtmb5cTGjFhcVG1w21FKKt0=";
+    hash = "sha256-EeGTuvzPh7qV4NaK9FO4Fq9MkXY5aTMc3cY6WKdWRtQ=";
   };
 
   build-system = [ setuptools ];
