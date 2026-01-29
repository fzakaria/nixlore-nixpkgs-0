From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.meteofrance-api: 1.4.0 -> 1.5.0
Date: Thu, 29 Jan 2026 00:17:08 +0000
Message-ID: <484909.patch.7f879bfb3fda@nixpkgs.nixlore.dev>
In-Reply-To: <484909@nixpkgs.nixlore.dev>
References: <484909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484909/commits/7f879bfb3fda4ea62338bb6164dc96ae3bd2ed15
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hacf-fr/meteofrance-api/compare/v1.4.0...v1.5.0

Changelog: https://github.com/hacf-fr/meteofrance-api/releases/tag/v1.5.0
---
 pkgs/development/python-modules/meteofrance-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/meteofrance-api/default.nix b/pkgs/development/python-modules/meteofrance-api/default.nix
index ed506fc4d49d..fe4e141b9c15 100644
--- a/pkgs/development/python-modules/meteofrance-api/default.nix
+++ b/pkgs/development/python-modules/meteofrance-api/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "meteofrance-api";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "hacf-fr";
     repo = "meteofrance-api";
     tag = "v${version}";
-    hash = "sha256-5zqmzPbzC9IUZ+y1FRh+u1gds/ZdGeRm5/ajQf8UKTQ=";
+    hash = "sha256-zvfFMxXbCul14OXaoRdjMWKW3FYyTUcYGklHgb04nvA=";
   };
 
   build-system = [ poetry-core ];
