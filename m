From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.types-colorama: 0.4.15.20250801 -> 0.4.15.20260508
Date: Sat, 11 Jul 2026 14:58:41 +0000
Message-ID: <540775.patch.670bb0e56932@nixpkgs.nixlore.dev>
In-Reply-To: <540775@nixpkgs.nixlore.dev>
References: <540775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540775/commits/670bb0e5693268b82bed6e226c02351bd1ea2c91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-colorama/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-colorama/default.nix b/pkgs/development/python-modules/types-colorama/default.nix
index e176716e7cf3..acfb779324c5 100644
--- a/pkgs/development/python-modules/types-colorama/default.nix
+++ b/pkgs/development/python-modules/types-colorama/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "types-colorama";
-  version = "0.4.15.20250801";
+  version = "0.4.15.20260508";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_colorama";
     inherit version;
-    hash = "sha256-AlZdE9aJY9EiN9PzMPXs1iKjF597WxTufxYUYnDDV/U=";
+    hash = "sha256-OokWA55XRSvSH1fmdOHyIcqeTzGYk8Xju9N7hFwn2OY=";
   };
 
   nativeBuildInputs = [ setuptools ];
