From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.imeon-inverter-api: 0.3.14 -> 0.3.16
Date: Fri, 05 Sep 2025 23:41:16 +0000
Message-ID: <440543.patch.2122ea3f1992@nixpkgs.nixlore.dev>
In-Reply-To: <440543@nixpkgs.nixlore.dev>
References: <440543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440543/commits/2122ea3f1992b390632828ee6744df1d7a91e13e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Imeon-Inverters-for-Home-Assistant/inverter-api/releases/tag/0.3.16
---
 .../development/python-modules/imeon-inverter-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imeon-inverter-api/default.nix b/pkgs/development/python-modules/imeon-inverter-api/default.nix
index be30b1c7fd05..5290f7b6bb40 100644
--- a/pkgs/development/python-modules/imeon-inverter-api/default.nix
+++ b/pkgs/development/python-modules/imeon-inverter-api/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "imeon-inverter-api";
-  version = "0.3.14";
+  version = "0.3.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Imeon-Inverters-for-Home-Assistant";
     repo = "inverter-api";
     tag = version;
-    hash = "sha256-zjG9rcKdV+o5M3yIRaxz93sP3u4Vfs8JhSSYzKdQi2I=";
+    hash = "sha256-zaGmzp9uOzjtDxca1EWGKQ/PYsKqMldv5mnxQlwfcX4=";
   };
 
   build-system = [ pdm-pep517 ];
