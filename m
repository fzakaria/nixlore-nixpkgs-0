From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysigma-backend-sqlite: 1.2.0 -> 1.2.4
Date: Mon, 03 Aug 2026 23:59:33 +0000
Message-ID: <548975.patch.bee61177b4f5@nixpkgs.nixlore.dev>
In-Reply-To: <548975@nixpkgs.nixlore.dev>
References: <548975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548975/commits/bee61177b4f53ee7c7755a6ec25a56a9000bdfe6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysigma-backend-sqlite/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix b/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix
index 523142bab12e..f9eeaeacb50a 100644
--- a/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysigma-backend-sqlite";
-  version = "1.2.0";
+  version = "1.2.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "pySigma-backend-sqlite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IANILJpA6b3uHzscVlSvQjux7LBkdj/rKtxM1nwWvs0=";
+    hash = "sha256-EB2artjgZs236pqSvxefjWpU/DyP3OgRnqTLgF23eHE=";
   };
 
   pythonRelaxDeps = [ "pysigma" ];
