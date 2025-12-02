From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.loro: 1.8.2 -> 1.10.0
Date: Tue, 02 Dec 2025 07:01:55 +0000
Message-ID: <467045.patch.21b9abc6f41d@nixpkgs.nixlore.dev>
In-Reply-To: <467045@nixpkgs.nixlore.dev>
References: <467045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467045/commits/21b9abc6f41d0db65938974531ee7b9e9ebb53c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/loro/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/loro/default.nix b/pkgs/development/python-modules/loro/default.nix
index 706c4b241e1e..603735cb904e 100644
--- a/pkgs/development/python-modules/loro/default.nix
+++ b/pkgs/development/python-modules/loro/default.nix
@@ -8,17 +8,17 @@
 
 buildPythonPackage rec {
   pname = "loro";
-  version = "1.8.2";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-0i3BfL7GUu2L9if4AaCjLieoe0R2oquW9FoC0WPXM64=";
+    hash = "sha256-DSBf7ojgNz+z3LzbIk0MKsq98/oHlumvGOy6xpn5ivs=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-pJJiwLHh10G9L+NZhxcCif2OP1cpjyNCaeG28YyYxmM=";
+    hash = "sha256-LDwERDWgoqlANa03t9bTYjInF4dPyJJ0cta+/jgS33I=";
   };
 
   build-system = [
