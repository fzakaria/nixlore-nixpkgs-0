From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dronecan: 1.0.26 -> 1.0.27
Date: Mon, 03 Nov 2025 14:18:18 +0000
Message-ID: <458119.patch.46b51d959a9c@nixpkgs.nixlore.dev>
In-Reply-To: <458119@nixpkgs.nixlore.dev>
References: <458119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458119/commits/46b51d959a9cbf006f300784349c202b9c66cd44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dronecan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dronecan/default.nix b/pkgs/development/python-modules/dronecan/default.nix
index dc7fceebc45b..3f84bd653d9a 100644
--- a/pkgs/development/python-modules/dronecan/default.nix
+++ b/pkgs/development/python-modules/dronecan/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "dronecan";
-  version = "1.0.26";
+  version = "1.0.27";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-D2odxa9ADswrg6rgKLTyQulHpGec1r0lWRUZDV5YvyE=";
+    hash = "sha256-m6xfk/2pKfzbr0fu2GUjJnRcicoZDWzhrGJ6DDs2rBw=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
