From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aardwolf: 0.2.12 -> 0.2.13
Date: Wed, 27 Aug 2025 08:37:22 +0000
Message-ID: <437446.patch.cdbfe6dfc0d7@nixpkgs.nixlore.dev>
In-Reply-To: <437446@nixpkgs.nixlore.dev>
References: <437446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437446/commits/cdbfe6dfc0d779029a571643c16b88a09df013ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aardwolf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aardwolf/default.nix b/pkgs/development/python-modules/aardwolf/default.nix
index cb55b37897db..993a187799db 100644
--- a/pkgs/development/python-modules/aardwolf/default.nix
+++ b/pkgs/development/python-modules/aardwolf/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "aardwolf";
-  version = "0.2.12";
+  version = "0.2.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "skelsec";
     repo = "aardwolf";
     tag = version;
-    hash = "sha256-CMO3qhxYmwB9kWIiHWV/0gAfs/yCnHzpfNYLTy4wX78=";
+    hash = "sha256-8QXPvfVeT3qadxTvt/LQX3XM5tGj6SpfOhP/9xcZHW4=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
