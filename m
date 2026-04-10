From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.oslo-utils: 10.0.0 -> 10.0.1
Date: Fri, 10 Apr 2026 17:25:14 +0000
Message-ID: <508686.patch.e3c1b1e1cd65@nixpkgs.nixlore.dev>
In-Reply-To: <508686@nixpkgs.nixlore.dev>
References: <508686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508686/commits/e3c1b1e1cd65cc22c21f16b2e58331a9786c43e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oslo-utils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-utils/default.nix b/pkgs/development/python-modules/oslo-utils/default.nix
index 95c299a205b6..9237fd3d6d8e 100644
--- a/pkgs/development/python-modules/oslo-utils/default.nix
+++ b/pkgs/development/python-modules/oslo-utils/default.nix
@@ -35,13 +35,13 @@
 
 buildPythonPackage rec {
   pname = "oslo-utils";
-  version = "10.0.0";
+  version = "10.0.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "oslo_utils";
     inherit version;
-    hash = "sha256-u0ZxPnYNlERqCE9elMHPJzk1NpMIrYjuW1OReSPZw5M=";
+    hash = "sha256-Ib/Cm7TBzZr7TvdB+445Ro+lSF5gcX9PkPOtPc6KHyI=";
   };
 
   postPatch =
