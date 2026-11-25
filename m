From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyxnat: 1.6.4 -> 1.6.5
Date: Wed, 25 Nov 2026 22:21:17 +0000
Message-ID: <593320.patch.f95fd12643be@nixpkgs.nixlore.dev>
In-Reply-To: <593320@nixpkgs.nixlore.dev>
References: <593320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593320/commits/f95fd12643be23d08192a04d733c00b2456e9d88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyxnat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyxnat/default.nix b/pkgs/development/python-modules/pyxnat/default.nix
index 810aa7a736dc..ea8db815ff7c 100644
--- a/pkgs/development/python-modules/pyxnat/default.nix
+++ b/pkgs/development/python-modules/pyxnat/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "pyxnat";
-  version = "1.6.4";
+  version = "1.6.5";
   pyproject = true;
 
   # PyPI dist missing test configuration files:
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "pyxnat";
     repo = "pyxnat";
     tag = version;
-    hash = "sha256-Dhidc5KOzx/S0sr4D7Oc8lvSDT0y8bGDNTAJy/6n8mA=";
+    hash = "sha256-8oOMS/ilao3cVwBqfRHph6L0VdKIdRX5HAdBLiA6WMs=";
   };
 
   build-system = [ setuptools ];
