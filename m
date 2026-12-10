From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.colcon: 0.21.3 -> 0.21.4
Date: Thu, 10 Dec 2026 12:42:28 +0000
Message-ID: <600330.patch.04b5b6c2a64e@nixpkgs.nixlore.dev>
In-Reply-To: <600330@nixpkgs.nixlore.dev>
References: <600330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600330/commits/04b5b6c2a64ed3916ab55092fea0cd17ab962cab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colcon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/colcon/default.nix b/pkgs/development/python-modules/colcon/default.nix
index 7224b67214d4..26670acdcf07 100644
--- a/pkgs/development/python-modules/colcon/default.nix
+++ b/pkgs/development/python-modules/colcon/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "colcon-core";
-  version = "0.21.3";
+  version = "0.21.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "colcon";
     repo = "colcon-core";
     tag = version;
-    hash = "sha256-ZjfOgw/fvRe1WhZTX7FdExsN95PNOrKcy46/m3JeerA=";
+    hash = "sha256-dNYsI8ZOfjNdFuxPL/XTXHN70JWVLSZCRQHzICItX9M=";
   };
 
   # Upstream tracking issue: https://github.com/ros2/ros2/issues/1738
