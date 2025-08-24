From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.svg-path: 6.3 -> 7.0
Date: Sun, 24 Aug 2025 17:55:39 +0000
Message-ID: <436530.patch.047e6c1274b9@nixpkgs.nixlore.dev>
In-Reply-To: <436530@nixpkgs.nixlore.dev>
References: <436530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436530/commits/047e6c1274b9bc063be213ed5de662dadfb9cfe6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/svg-path/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/svg-path/default.nix b/pkgs/development/python-modules/svg-path/default.nix
index 29214f575714..5af2a0c1bb27 100644
--- a/pkgs/development/python-modules/svg-path/default.nix
+++ b/pkgs/development/python-modules/svg-path/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "svg.path";
-  version = "6.3";
+  version = "7.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "regebro";
     repo = "svg.path";
     tag = version;
-    hash = "sha256-qes6cKw/Ok0WgcPO/NPuREVNUbnlhm82jF90dK7Ay8U=";
+    hash = "sha256-x1u56O3HilA7Zmkrsot6Nh9E1e88qHwYnk1ySs08tbQ=";
   };
 
   build-system = [ setuptools ];
