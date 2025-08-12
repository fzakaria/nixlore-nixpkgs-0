From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fast-simplification: 0.1.11 -> 0.1.12
Date: Tue, 12 Aug 2025 07:04:38 +0000
Message-ID: <433011.patch.af30a2af6317@nixpkgs.nixlore.dev>
In-Reply-To: <433011@nixpkgs.nixlore.dev>
References: <433011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433011/commits/af30a2af63171322eb6e26bc64b3101fde98c3ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fast-simplification/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fast-simplification/default.nix b/pkgs/development/python-modules/fast-simplification/default.nix
index 9b54726c898b..37d444ff11d7 100644
--- a/pkgs/development/python-modules/fast-simplification/default.nix
+++ b/pkgs/development/python-modules/fast-simplification/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "fast-simplification";
-  version = "0.1.11";
+  version = "0.1.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyvista";
     repo = "fast-simplification";
     tag = "v${version}";
-    hash = "sha256-3mqcFTNrq1W376ctJJumzeQccaB4cvoTNW8BHEnv5t8=";
+    hash = "sha256-OhVJKYmJR+A6JDaM/7Bfkc4PNlhsc6NgRNU+SokCg1U=";
   };
 
   build-system = [
