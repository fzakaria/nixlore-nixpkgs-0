From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.redisvl: 0.33.0 -> 0.34.0
Date: Sun, 06 Dec 2026 01:31:52 +0000
Message-ID: <598164.patch.8da166a0db8e@nixpkgs.nixlore.dev>
In-Reply-To: <598164@nixpkgs.nixlore.dev>
References: <598164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598164/commits/8da166a0db8e01260627546f5d8cf7e902a4c4f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/redisvl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/redisvl/default.nix b/pkgs/development/python-modules/redisvl/default.nix
index c1e3d2e25503..e6b30e2fa41d 100644
--- a/pkgs/development/python-modules/redisvl/default.nix
+++ b/pkgs/development/python-modules/redisvl/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "redisvl";
-  version = "0.33.0";
+  version = "0.34.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "redis-vl-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XtNmRTxGenHuT5nLFfDx1gc+Eje6bdSi8PTk0d5i9UU=";
+    hash = "sha256-EATsXncU9vT4n6Zj0zhg2fLuyz5GXKyCcd36cnt9mS0=";
   };
 
   build-system = [ hatchling ];
