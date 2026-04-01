From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.colcon-package-information: 0.4.0 -> 0.4.1
Date: Wed, 01 Apr 2026 18:09:17 +0000
Message-ID: <505761.patch.a01794463539@nixpkgs.nixlore.dev>
In-Reply-To: <505761@nixpkgs.nixlore.dev>
References: <505761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505761/commits/a0179446353996ce90ba779baed26172844482ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/colcon-package-information/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/colcon-package-information/default.nix b/pkgs/development/python-modules/colcon-package-information/default.nix
index 9548db48ea36..6097a1b890ba 100644
--- a/pkgs/development/python-modules/colcon-package-information/default.nix
+++ b/pkgs/development/python-modules/colcon-package-information/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "colcon-package-information";
-  version = "0.4.0";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "colcon";
     repo = "colcon-package-information";
     tag = version;
-    hash = "sha256-BnDrnIgzXrNAPIg7sr8CcaVdisplJdAvjyZ28r4o/wI=";
+    hash = "sha256-1l2c1f0Ppp7EqOtIdaTFpwY74J6OLTg2gK7bbeYmZ5Y=";
   };
 
   build-system = [ setuptools ];
