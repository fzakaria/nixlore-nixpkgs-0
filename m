From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylibdmtx: 0.1.10 -> 0.1.11
Date: Thu, 28 Aug 2025 21:53:53 +0000
Message-ID: <438050.patch.23822bc18c00@nixpkgs.nixlore.dev>
In-Reply-To: <438050@nixpkgs.nixlore.dev>
References: <438050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438050/commits/23822bc18c00fdb0025b04891852f238b61c80c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylibdmtx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylibdmtx/default.nix b/pkgs/development/python-modules/pylibdmtx/default.nix
index a74e24e0be39..93bcd8b2f53a 100644
--- a/pkgs/development/python-modules/pylibdmtx/default.nix
+++ b/pkgs/development/python-modules/pylibdmtx/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pylibdmtx";
-  version = "0.1.10";
+  version = "0.1.11";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "NaturalHistoryMuseum";
     repo = "pylibdmtx";
     rev = "v${version}";
-    hash = "sha256-vNWzhO4V0mj4eItZ0Z5UG9RBCqprIcgMGNyIe1+mXWY=";
+    hash = "sha256-HSHh80iRCbDM/eihepEzY7KCLAfgTSZS3PP1Q9JFNPo=";
   };
 
   # Change:
