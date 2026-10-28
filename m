From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.osmium: 4.3.1 -> 4.3.2
Date: Wed, 28 Oct 2026 13:17:32 +0000
Message-ID: <580052.patch.c8944aae885f@nixpkgs.nixlore.dev>
In-Reply-To: <580052@nixpkgs.nixlore.dev>
References: <580052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580052/commits/c8944aae885f4091a8c13c553afd5f02dfce666f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osmium/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/osmium/default.nix b/pkgs/development/python-modules/osmium/default.nix
index ad446f84cfb5..c7140d3fc0f2 100644
--- a/pkgs/development/python-modules/osmium/default.nix
+++ b/pkgs/development/python-modules/osmium/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "osmium";
-  version = "4.3.1";
+  version = "4.3.2";
   pyproject = true;
 
   disabled = isPyPy;
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "osmcode";
     repo = "pyosmium";
     tag = "v${version}";
-    hash = "sha256-lEkT+3R6200XarMW1oZcOzMLPviDcpG8kQilXVWOyu0=";
+    hash = "sha256-Bwk/PKxzT2sP3HZihG4hXOPAnChr7BJwx6Z2d2+Y/20=";
   };
 
   build-system = [
