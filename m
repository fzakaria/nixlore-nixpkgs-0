From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.frida-python: 17.16.4 -> 17.17.0
Date: Sun, 09 Aug 2026 00:06:39 +0000
Message-ID: <550651.patch.24a3f48d52d6@nixpkgs.nixlore.dev>
In-Reply-To: <550651@nixpkgs.nixlore.dev>
References: <550651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550651/commits/24a3f48d52d6be6565237c7439868e4f3684c35b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/frida-python/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/frida-python/default.nix b/pkgs/development/python-modules/frida-python/default.nix
index c397b4d8b6c7..14c3bfe0c596 100644
--- a/pkgs/development/python-modules/frida-python/default.nix
+++ b/pkgs/development/python-modules/frida-python/default.nix
@@ -5,7 +5,7 @@
   buildPythonPackage,
 }:
 let
-  version = "17.16.4";
+  version = "17.17.0";
   format = "wheel";
   inherit (stdenvNoCC.hostPlatform) system;
 
@@ -13,15 +13,15 @@ let
   pypiMeta =
     {
       x86_64-linux = {
-        hash = "sha256-y2TNsDYkTdv9I2yLr2vXCRf3T9UEhSsIkz6vh9qm4oQ=";
+        hash = "sha256-0+Qjkxjvi0xUV8Wc3NaEsq+iwPLKIFnfZ/MMlrvhx5w=";
         platform = "manylinux1_x86_64";
       };
       aarch64-linux = {
-        hash = "sha256-LXewYvD/aCCORmL415DNScCFM3Xyl20EjZN5CXKB8JM=";
+        hash = "sha256-VRuhYdwjGhN8MA7Ya3n+gF+PtZvAtmWCixUWCXLBWtQ=";
         platform = "manylinux2014_aarch64";
       };
       aarch64-darwin = {
-        hash = "sha256-/eYKR+UW5oXvVidG1RRIMrGEgaXIS9C1QW050wzbVbQ=";
+        hash = "sha256-PzgClRZVAPbQ3Z41kidWNqYBKioYE+YrOuFYqwep7tM=";
         platform = "macosx_11_0_arm64";
       };
     }
