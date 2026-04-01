From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iapws: 1.5.4 -> 1.5.5
Date: Wed, 01 Apr 2026 11:14:16 +0000
Message-ID: <505664.patch.b5dd558ba086@nixpkgs.nixlore.dev>
In-Reply-To: <505664@nixpkgs.nixlore.dev>
References: <505664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505664/commits/b5dd558ba0869909effa372277d7c63ed8a29caf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iapws/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iapws/default.nix b/pkgs/development/python-modules/iapws/default.nix
index b146f948d7bd..43179ef17252 100644
--- a/pkgs/development/python-modules/iapws/default.nix
+++ b/pkgs/development/python-modules/iapws/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "iapws";
-  version = "1.5.4";
+  version = "1.5.5";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-nw+qOaln12/F5flfYdki4TVFMZLgK/h10HJC8T1uqlU=";
+    hash = "sha256-yG4eFxVRh3/pzrA+5BXkpJBtLlJpj/nVZWeEYJc5300=";
   };
 
   propagatedBuildInputs = [ scipy ];
