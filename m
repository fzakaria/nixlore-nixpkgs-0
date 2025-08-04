From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.rstcheck: 6.2.4 -> 6.2.5
Date: Mon, 04 Aug 2025 14:37:15 +0000
Message-ID: <430953.patch.bb54a5861830@nixpkgs.nixlore.dev>
In-Reply-To: <430953@nixpkgs.nixlore.dev>
References: <430953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430953/commits/bb54a5861830edc3cbb53d1506aa137474c9cad9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rstcheck/rstcheck/compare/refs/tags/v6.2.4...refs/tags/v6.2.5

Changelog: https://github.com/rstcheck/rstcheck/blob/v6.2.5/CHANGELOG.md
---
 pkgs/development/python-modules/rstcheck/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rstcheck/default.nix b/pkgs/development/python-modules/rstcheck/default.nix
index e188bd30c836..16d4643df8fd 100644
--- a/pkgs/development/python-modules/rstcheck/default.nix
+++ b/pkgs/development/python-modules/rstcheck/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "rstcheck";
-  version = "6.2.4";
+  version = "6.2.5";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "rstcheck";
     repo = "rstcheck";
     tag = "v${version}";
-    hash = "sha256-CB8UtYAJpPrUOGgHOIp9Ts0GaID6GdtKHWD/ihxRoNg=";
+    hash = "sha256-ajevEHCsPvr5e4K8I5AfxFZ+Vo1quaGUKFIEB9Wlobc=";
   };
 
   build-system = [
