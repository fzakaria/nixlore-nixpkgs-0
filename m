From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spatialmath-python: 1.1.15 -> 1.1.16
Date: Tue, 05 May 2026 10:35:05 +0000
Message-ID: <516815.patch.47aaea3a69c4@nixpkgs.nixlore.dev>
In-Reply-To: <516815@nixpkgs.nixlore.dev>
References: <516815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516815/commits/47aaea3a69c4a808697b1bec0bad18b119e0b0b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/spatialmath-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spatialmath-python/default.nix b/pkgs/development/python-modules/spatialmath-python/default.nix
index 7502b5e89b31..d2f43aa9f3ab 100644
--- a/pkgs/development/python-modules/spatialmath-python/default.nix
+++ b/pkgs/development/python-modules/spatialmath-python/default.nix
@@ -15,13 +15,13 @@
 
 buildPythonPackage rec {
   pname = "spatialmath-python";
-  version = "1.1.15";
+  version = "1.1.16";
   pyproject = true;
 
   src = fetchPypi {
     pname = "spatialmath_python";
     inherit version;
-    hash = "sha256-yrcPLNN15hB4WMkB8TSNWU9QnV8sEh8EL9HNQrrXPd8=";
+    hash = "sha256-6y8EOxxXuqsDTAHW0wKOq4D17GjqouyJy5VyEHwzaiI=";
   };
 
   build-system = [
