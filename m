From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.segyio: 1.9.14 -> 1.9.15
Date: Thu, 05 Nov 2026 18:17:49 +0000
Message-ID: <583713.patch.10a4a60bafb0@nixpkgs.nixlore.dev>
In-Reply-To: <583713@nixpkgs.nixlore.dev>
References: <583713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583713/commits/10a4a60bafb00ab40818e822a8196843f7008e66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/segyio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/segyio/default.nix b/pkgs/development/python-modules/segyio/default.nix
index e12e895bb201..81c243cb6cdc 100644
--- a/pkgs/development/python-modules/segyio/default.nix
+++ b/pkgs/development/python-modules/segyio/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "segyio";
-  version = "1.9.14";
+  version = "1.9.15";
   pyproject = false; # Built with cmake
 
   postPatch = ''
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "equinor";
     repo = "segyio";
     tag = "v${version}";
-    hash = "sha256-Gprxxz4wUDrThCghW1Z1dHTjeJCrcDxuwguVC+i+ydc=";
+    hash = "sha256-1qbpbJcyxgm//E+ehcij655lDoqGDbxyEVaBiso0P2c=";
   };
 
   nativeBuildInputs = [
