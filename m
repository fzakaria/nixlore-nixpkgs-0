From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ds-reporting-lib: 6.0.0b3 -> 6.0.0b5
Date: Fri, 14 Nov 2025 17:56:54 +0000
Message-ID: <461650.patch.a29b04a8a251@nixpkgs.nixlore.dev>
In-Reply-To: <461650@nixpkgs.nixlore.dev>
References: <461650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461650/commits/a29b04a8a2511c84370483c414f844d61e021a21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ds-reporting-lib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ds-reporting-lib/default.nix b/pkgs/development/python-modules/ds-reporting-lib/default.nix
index 26697a6033ae..45477ea9dd8c 100644
--- a/pkgs/development/python-modules/ds-reporting-lib/default.nix
+++ b/pkgs/development/python-modules/ds-reporting-lib/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "ds-reporting-lib";
-  version = "6.0.0b3";
+  version = "6.0.0b5";
   pyproject = true;
 
   # pypi because library is embedded into another project's repo
   src = fetchPypi {
     inherit version;
     pname = "ds_reporting_lib";
-    hash = "sha256-0C/UgAM7VIWEjuRq1ZCTL5CjJ6OK+0/Yw+AN4j7jj6E=";
+    hash = "sha256-hxjNRUOorjjbuJkFpscTN3VB5NJywLZ6Ux+dB1Q1FyU=";
   };
 
   build-system = [ setuptools ];
