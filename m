From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyrejseplan: 1.0.9 -> 1.0.10
Date: Fri, 23 Oct 2026 12:51:27 +0000
Message-ID: <577842.patch.e55f7bfc303d@nixpkgs.nixlore.dev>
In-Reply-To: <577842@nixpkgs.nixlore.dev>
References: <577842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577842/commits/e55f7bfc303d2b13667e2c2fbccfbe9d7b770a7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrejseplan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyrejseplan/default.nix b/pkgs/development/python-modules/pyrejseplan/default.nix
index 411e58fff7a3..952b7c1f16e2 100644
--- a/pkgs/development/python-modules/pyrejseplan/default.nix
+++ b/pkgs/development/python-modules/pyrejseplan/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyrejseplan";
-  version = "1.0.9";
+  version = "1.0.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Jawar19";
     repo = "pyRejseplan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ptbGXm0i2DZlE4/LWVE73d2c0oWjriUlKUv4JbGoua8=";
+    hash = "sha256-upfIXTzyMryIcLyKNWJyxsnko19PthAtOCjsWqFWnqE=";
   };
 
   build-system = [
