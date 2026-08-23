From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python3Packages.airportsdata: 20251008 -> 20260803
Date: Sun, 23 Aug 2026 23:51:41 +0000
Message-ID: <555900.patch.675324c7eb3e@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/675324c7eb3e366a266093dbe1c020f5ffcbe597
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mborsetti/airportsdata/compare/v20251008...v20260803

Changelog: https://github.com/mborsetti/airportsdata/releases/tag/v20260803
---
 pkgs/development/python-modules/airportsdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/airportsdata/default.nix b/pkgs/development/python-modules/airportsdata/default.nix
index f34bb1e93167..f42f33ec571f 100644
--- a/pkgs/development/python-modules/airportsdata/default.nix
+++ b/pkgs/development/python-modules/airportsdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "airportsdata";
-  version = "20251008";
+  version = "20260803";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mborsetti";
     repo = "airportsdata";
     tag = "v${version}";
-    hash = "sha256-9Y4W5yhICiB5Py36RoVTe7obVtKUaUf0du2i1AihFdE=";
+    hash = "sha256-5DoVSRfv6/vVhvSRPB95I2wEzUYBlhn9QXlN0EpHxE0=";
   };
 
   build-system = [ setuptools ];
