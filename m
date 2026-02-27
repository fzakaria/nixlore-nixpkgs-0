From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oracledb: 3.4.1 -> 4.0.2
Date: Fri, 27 Feb 2026 00:03:12 +0000
Message-ID: <494521.patch.aa66ef651bd4@nixpkgs.nixlore.dev>
In-Reply-To: <494521@nixpkgs.nixlore.dev>
References: <494521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494521/commits/aa66ef651bd4fc88278d930f58151d4ced394ab9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oracledb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oracledb/default.nix b/pkgs/development/python-modules/oracledb/default.nix
index e9b2c1d054e3..41cb8ccb3ac3 100644
--- a/pkgs/development/python-modules/oracledb/default.nix
+++ b/pkgs/development/python-modules/oracledb/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "oracledb";
-  version = "3.4.1";
+  version = "4.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     repo = "python-oracledb";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-Pwbb+/vzNnliBpcDmOpkkNMVI/cPbJY+yMIKKR6m01w=";
+    hash = "sha256-xT2PWP6kQ0K+9kxe0vNWY5+kMyKZ1J7toiEZBxfsAGE=";
   };
 
   build-system = [
