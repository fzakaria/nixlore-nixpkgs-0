From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.execnb: 0.3.2 -> 0.3.4
Date: Sat, 11 Apr 2026 12:44:18 +0000
Message-ID: <508957.patch.2a757031d2bb@nixpkgs.nixlore.dev>
In-Reply-To: <508957@nixpkgs.nixlore.dev>
References: <508957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508957/commits/2a757031d2bb7949b1c0e55e7531894437510fc3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/execnb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/execnb/default.nix b/pkgs/development/python-modules/execnb/default.nix
index 56bfdfd766df..b0089cbae7bb 100644
--- a/pkgs/development/python-modules/execnb/default.nix
+++ b/pkgs/development/python-modules/execnb/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "execnb";
-  version = "0.3.2";
+  version = "0.3.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-cj0By2OIwRKtDroUJGN8EFrS++2Vx4m6/3IWB4+uQdo=";
+    hash = "sha256-2ttR/KDOeXYnnCKQ1/5+ZLEWrlz6nmWFly496nWZbAw=";
   };
 
   pythonRelaxDeps = [ "fastcore" ];
