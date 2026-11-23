From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycaption: 2.3.16 -> 2.3.17
Date: Mon, 23 Nov 2026 01:57:17 +0000
Message-ID: <591937.patch.d47e8c121426@nixpkgs.nixlore.dev>
In-Reply-To: <591937@nixpkgs.nixlore.dev>
References: <591937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591937/commits/d47e8c121426ccf169081a3ed8528f2fd84dec67
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycaption/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycaption/default.nix b/pkgs/development/python-modules/pycaption/default.nix
index a85f33fc048c..039f762b765d 100644
--- a/pkgs/development/python-modules/pycaption/default.nix
+++ b/pkgs/development/python-modules/pycaption/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pycaption";
-  version = "2.3.16";
+  version = "2.3.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pbs";
     repo = "pycaption";
     tag = finalAttrs.version;
-    hash = "sha256-UB36+tder06D3TLuVWAae+djcVcQBZCwPFXPD9+klWY=";
+    hash = "sha256-+uxNTbPp+xRsxoLKmAPIcDM6QI2IpFwS84GDdnCJgNI=";
   };
 
   build-system = [ setuptools ];
