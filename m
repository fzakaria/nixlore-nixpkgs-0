From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.glueviz: 1.24.1 -> 1.27.0
Date: Wed, 18 Feb 2026 11:43:14 +0000
Message-ID: <491744.patch.2d7bbea2ed2b@nixpkgs.nixlore.dev>
In-Reply-To: <491744@nixpkgs.nixlore.dev>
References: <491744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491744/commits/2d7bbea2ed2b7c74ad815a0bf7dd0ef644cb76c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/glueviz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/glueviz/default.nix b/pkgs/development/python-modules/glueviz/default.nix
index f9485e0b62e3..4c698cf396b1 100644
--- a/pkgs/development/python-modules/glueviz/default.nix
+++ b/pkgs/development/python-modules/glueviz/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "glueviz";
-  version = "1.24.1";
+  version = "1.27.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "glue-viz";
     repo = "glue";
     tag = "v${version}";
-    hash = "sha256-21XFH1fIt8vLd0blZJn6ZRmLJaof/E30zHrBVLjXOaA=";
+    hash = "sha256-9uILbcf/Fy0GT4WG+NuGKmbiQIjrAFeOlCCYau1mHqg=";
   };
 
   buildInputs = [ pyqt-builder ];
