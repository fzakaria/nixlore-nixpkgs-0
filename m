From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.casaconfig: 1.5.0 -> 1.5.2
Date: Fri, 02 Oct 2026 23:54:23 +0000
Message-ID: <569619.patch.b697a42115d6@nixpkgs.nixlore.dev>
In-Reply-To: <569619@nixpkgs.nixlore.dev>
References: <569619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569619/commits/b697a42115d66934d7b9eccc48a9af7fb3c33285
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/casaconfig/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/casaconfig/default.nix b/pkgs/development/python-modules/casaconfig/default.nix
index ffb729d80fdb..3a7c67f08d4d 100644
--- a/pkgs/development/python-modules/casaconfig/default.nix
+++ b/pkgs/development/python-modules/casaconfig/default.nix
@@ -7,13 +7,13 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "casaconfig";
-  version = "1.5.0";
+  version = "1.5.2";
 
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-/O0rzef1Yqn+ezjTWfe1oRIh6FyU1W3Ev9tuXldukys=";
+    hash = "sha256-Xvg+d8ytsEQFq+y7wggJkl8Q+45bmrCY/vTroXijJKw=";
   };
 
   build-system = [ setuptools ];
