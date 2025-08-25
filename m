From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-ujson: 5.10.0.20250326 -> 5.10.0.20250822
Date: Mon, 25 Aug 2025 01:46:08 +0000
Message-ID: <436631.patch.d343eb3aa254@nixpkgs.nixlore.dev>
In-Reply-To: <436631@nixpkgs.nixlore.dev>
References: <436631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436631/commits/d343eb3aa254c4c21889821c8ff619e073bc74f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-ujson/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-ujson/default.nix b/pkgs/development/python-modules/types-ujson/default.nix
index 1033f806a117..9c82fa09867c 100644
--- a/pkgs/development/python-modules/types-ujson/default.nix
+++ b/pkgs/development/python-modules/types-ujson/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "types-ujson";
-  version = "5.10.0.20250326";
+  version = "5.10.0.20250822";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_ujson";
     inherit version;
-    hash = "sha256-VGngXywx7LPEwCZ8yP5BvNEWgm+7Te1pgBpkXGh90BQ=";
+    hash = "sha256-CnlVWOH3hTI3PPPwPzWx8IvGDVLZJBh7l5le41l7oAY=";
   };
 
   build-system = [ setuptools ];
