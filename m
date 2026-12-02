From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyvcd: 0.5.1 -> 0.5.2
Date: Wed, 02 Dec 2026 10:12:41 +0000
Message-ID: <596534.patch.dacbe9fe8adf@nixpkgs.nixlore.dev>
In-Reply-To: <596534@nixpkgs.nixlore.dev>
References: <596534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596534/commits/dacbe9fe8adf3d90cc97b324c9b2a08b0ecd9b05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvcd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvcd/default.nix b/pkgs/development/python-modules/pyvcd/default.nix
index c433c1f1c625..906c25326245 100644
--- a/pkgs/development/python-modules/pyvcd/default.nix
+++ b/pkgs/development/python-modules/pyvcd/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "pyvcd";
-  version = "0.5.1";
+  version = "0.5.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-zSmPXZA4qMuYvUrdvXtFk1Y+MgEElX5wXelJuZOO1/c=";
+    hash = "sha256-O+DgFduRkas4m28L9dhtZl02yNkDqcny14GOyAbkMYc=";
   };
 
   build-system = [ uv-build ];
