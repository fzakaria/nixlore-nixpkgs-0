From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-serializable: 2.1.0 -> 2.2.0
Date: Wed, 11 Nov 2026 11:09:45 +0000
Message-ID: <586676.patch.13dd59f67815@nixpkgs.nixlore.dev>
In-Reply-To: <586676@nixpkgs.nixlore.dev>
References: <586676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586676/commits/13dd59f678150d4e3334273ee549e57b13cffbf1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-serializable/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-serializable/default.nix b/pkgs/development/python-modules/py-serializable/default.nix
index ca630098030a..406f14ccae23 100644
--- a/pkgs/development/python-modules/py-serializable/default.nix
+++ b/pkgs/development/python-modules/py-serializable/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "py-serializable";
-  version = "2.1.0";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "madpah";
     repo = "serializable";
     tag = "v${version}";
-    hash = "sha256-nou1/80t9d2iKOdZZbcN4SI3dlvuC8T55KMCP/cDEEU=";
+    hash = "sha256-ao/PWyUAuVewe/BmugsEubtFkOSJ+wGDn/Vh01ctKP4=";
   };
 
   build-system = [ poetry-core ];
