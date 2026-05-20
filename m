From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zcc-helper: 3.8 -> 3.8.1dev1
Date: Wed, 20 May 2026 13:43:26 +0000
Message-ID: <522239.patch.321cf190c8a9@nixpkgs.nixlore.dev>
In-Reply-To: <522239@nixpkgs.nixlore.dev>
References: <522239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522239/commits/321cf190c8a9e96037e69e9432556f48683c4e65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zcc-helper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zcc-helper/default.nix b/pkgs/development/python-modules/zcc-helper/default.nix
index 7785d2e66e25..b86eb1784b52 100644
--- a/pkgs/development/python-modules/zcc-helper/default.nix
+++ b/pkgs/development/python-modules/zcc-helper/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "zcc-helper";
-  version = "3.8";
+  version = "3.8.1dev1";
   pyproject = true;
 
   src = fetchFromBitbucket {
     owner = "mark_hannon";
     repo = "zcc";
     rev = "release_${version}";
-    hash = "sha256-8jbDhlYIgmC0U6w9UY6PGvCnSDFiC/uBib08fikeabk=";
+    hash = "sha256-+Mu8bq7pP+C/wqflBCtiw1IGL83/25nr+ZsoWsrrTzo=";
   };
 
   build-system = [ setuptools ];
