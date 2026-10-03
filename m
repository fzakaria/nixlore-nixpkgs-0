From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-pooldose: 0.9.14 -> 0.9.15
Date: Sat, 03 Oct 2026 15:51:02 +0000
Message-ID: <569878.patch.acd5f1e0bb25@nixpkgs.nixlore.dev>
In-Reply-To: <569878@nixpkgs.nixlore.dev>
References: <569878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569878/commits/acd5f1e0bb25a0fc5a90fc16431ad9f2b6654fce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-pooldose/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-pooldose/default.nix b/pkgs/development/python-modules/python-pooldose/default.nix
index cdcbcfee2929..234e1921d821 100644
--- a/pkgs/development/python-modules/python-pooldose/default.nix
+++ b/pkgs/development/python-modules/python-pooldose/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-pooldose";
-  version = "0.9.14";
+  version = "0.9.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lmaertin";
     repo = "python-pooldose";
     tag = finalAttrs.version;
-    hash = "sha256-P/pINGef0bQJ+147/heOf4l/12Vdwd6F67vany9vFZY=";
+    hash = "sha256-2625W0k4tnrYxf3a35B4i5vwaU5ozzT62oXNbi4mv2M=";
   };
 
   build-system = [ setuptools ];
