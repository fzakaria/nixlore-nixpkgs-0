From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] python3Packages.azure-mgmt-servicefabricmanagedclusters: 2.0.0 -> 2.1.0b3
Date: Tue, 07 Jul 2026 09:42:34 +0000
Message-ID: <539213.patch.2caaa322eda4@nixpkgs.nixlore.dev>
In-Reply-To: <539213@nixpkgs.nixlore.dev>
References: <539213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539213/commits/2caaa322eda4a77f8fffba2721809473160fddd2
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../azure-mgmt-servicefabricmanagedclusters/default.nix    | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-servicefabricmanagedclusters/default.nix b/pkgs/development/python-modules/azure-mgmt-servicefabricmanagedclusters/default.nix
index 2d5ce361f696..d1d19196d78a 100644
--- a/pkgs/development/python-modules/azure-mgmt-servicefabricmanagedclusters/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-servicefabricmanagedclusters/default.nix
@@ -10,12 +10,13 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-servicefabricmanagedclusters";
-  version = "2.0.0";
+  version = "2.1.0b3";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-Bw+pMc0H9Gk8t4vaaOgwSMZ/zqzUJHGZ7keH+ylZnVw=";
+    pname = "azure_mgmt_servicefabricmanagedclusters";
+    inherit version;
+    hash = "sha256-52i8y0V2qy3yDP/mJi7zATE0+qi5H+F8Zcjnoc2qQTU=";
   };
 
   build-system = [ setuptools ];
