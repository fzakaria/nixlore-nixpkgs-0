From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.spatialmath-python: 1.1.16 -> 1.1.17
Date: Sat, 29 Aug 2026 10:21:27 +0000
Message-ID: <557657.patch.2ad833530c1d@nixpkgs.nixlore.dev>
In-Reply-To: <557657@nixpkgs.nixlore.dev>
References: <557657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557657/commits/2ad833530c1d1fdddec47d9b43ac2e96729454c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/spatialmath-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spatialmath-python/default.nix b/pkgs/development/python-modules/spatialmath-python/default.nix
index d2f43aa9f3ab..da6f29d7cf13 100644
--- a/pkgs/development/python-modules/spatialmath-python/default.nix
+++ b/pkgs/development/python-modules/spatialmath-python/default.nix
@@ -15,13 +15,13 @@
 
 buildPythonPackage rec {
   pname = "spatialmath-python";
-  version = "1.1.16";
+  version = "1.1.17";
   pyproject = true;
 
   src = fetchPypi {
     pname = "spatialmath_python";
     inherit version;
-    hash = "sha256-6y8EOxxXuqsDTAHW0wKOq4D17GjqouyJy5VyEHwzaiI=";
+    hash = "sha256-kRzJLAcKDQxa/VI34N86kiRw/H5LxNA0pl1HyAlujPg=";
   };
 
   build-system = [
