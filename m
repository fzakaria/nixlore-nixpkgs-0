From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywmspro: 0.3.2 -> 0.3.3
Date: Sun, 11 Jan 2026 01:46:34 +0000
Message-ID: <478898.patch.d550b6722fe1@nixpkgs.nixlore.dev>
In-Reply-To: <478898@nixpkgs.nixlore.dev>
References: <478898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478898/commits/d550b6722fe1bb9d42d3c20e493e24f85ab26c07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywmspro/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywmspro/default.nix b/pkgs/development/python-modules/pywmspro/default.nix
index 61d9571e057e..ab29bfcf57d4 100644
--- a/pkgs/development/python-modules/pywmspro/default.nix
+++ b/pkgs/development/python-modules/pywmspro/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pywmspro";
-  version = "0.3.2";
+  version = "0.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mback2k";
     repo = "pywmspro";
     tag = version;
-    hash = "sha256-o/+WjdU9+Vh1CnZYF2IsNpK5cubAFvsqANZ4GxrKFHI=";
+    hash = "sha256-cQ2qDVH7CfCj3he4f01tkwVrgCuE+NxSTeKINh75gxc=";
   };
 
   build-system = [
