From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-svg-hush: 0.3.0 -> 0.4.0
Date: Mon, 07 Dec 2026 02:33:47 +0000
Message-ID: <598561.patch.5ef56a37bd5f@nixpkgs.nixlore.dev>
In-Reply-To: <598561@nixpkgs.nixlore.dev>
References: <598561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598561/commits/5ef56a37bd5f6b598815ab88f969970865b181ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-svg-hush/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/py-svg-hush/default.nix b/pkgs/development/python-modules/py-svg-hush/default.nix
index ea8e97d1bc7b..b7b1922bc9e5 100644
--- a/pkgs/development/python-modules/py-svg-hush/default.nix
+++ b/pkgs/development/python-modules/py-svg-hush/default.nix
@@ -14,19 +14,19 @@
 
 buildPythonPackage rec {
   pname = "py-svg-hush";
-  version = "0.3.0";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jams2";
     repo = "py-svg-hush";
     tag = "v${version}";
-    hash = "sha256-UlPB746UyIexiOp/YSrf4yIF1BvegXv0Hk84k1m34LU=";
+    hash = "sha256-KGpldZGAXC/gKsDOQhdKCCJKVaj4i1xKpd10E83Jaxo=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-+uanZUeCdchcD/GU9Y61//TdzPQizWrEqyzNMoA8Gis=";
+    hash = "sha256-cAEMqYXVxQEIrBIAmHT8n7RFeGyTT52IZFsgr/d6Jdc=";
   };
 
   build-system = [
