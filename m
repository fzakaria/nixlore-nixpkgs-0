From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.angr-data: 0.2.0 -> 0.3.0
Date: Thu, 03 Dec 2026 17:47:18 +0000
Message-ID: <597140.patch.2ab7dcc49653@nixpkgs.nixlore.dev>
In-Reply-To: <597140@nixpkgs.nixlore.dev>
References: <597140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597140/commits/2ab7dcc496535a91bef5b65811bc9350279b7a50
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/angr/angr-data/compare/v0.2.0...v0.3.0

Changelog: https://github.com/angr/angr-data/releases/tag/v0.3.0
---
 pkgs/development/python-modules/angr-data/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/angr-data/default.nix b/pkgs/development/python-modules/angr-data/default.nix
index 0d04ba57e193..1e5588146d9c 100644
--- a/pkgs/development/python-modules/angr-data/default.nix
+++ b/pkgs/development/python-modules/angr-data/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "angr-data";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     owner = "angr";
     repo = "angr-data";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xnU3XWvYsQGaCFy2GEwkJvsVbZcg7pHqDXUEIftDRNg=";
+    hash = "sha256-Y1NZa/M/oZZh6m2CwBq9NGxPE7p4HZuqqaH9fm9ywJo=";
   };
 
   build-system = [ setuptools ];
