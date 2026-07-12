From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.frida-python: 17.15.3 -> 17.16.4
Date: Sun, 12 Jul 2026 14:04:58 +0000
Message-ID: <541050.patch.a0b653ac0752@nixpkgs.nixlore.dev>
In-Reply-To: <541050@nixpkgs.nixlore.dev>
References: <541050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541050/commits/a0b653ac07527b04bf9b1210800333075bc18612
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/frida-python/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/frida-python/default.nix b/pkgs/development/python-modules/frida-python/default.nix
index b27adaa57ef1..c397b4d8b6c7 100644
--- a/pkgs/development/python-modules/frida-python/default.nix
+++ b/pkgs/development/python-modules/frida-python/default.nix
@@ -5,7 +5,7 @@
   buildPythonPackage,
 }:
 let
-  version = "17.15.3";
+  version = "17.16.4";
   format = "wheel";
   inherit (stdenvNoCC.hostPlatform) system;
 
@@ -13,15 +13,15 @@ let
   pypiMeta =
     {
       x86_64-linux = {
-        hash = "sha256-q8E4uhzfFyZV7P/Bft+UviaKX78z49TkXBM7p0oQ/HY=";
+        hash = "sha256-y2TNsDYkTdv9I2yLr2vXCRf3T9UEhSsIkz6vh9qm4oQ=";
         platform = "manylinux1_x86_64";
       };
       aarch64-linux = {
-        hash = "sha256-00gr7AWA0ynXmZrvNWphPWkkpeDOOqWIZMKe+jbeAFA=";
+        hash = "sha256-LXewYvD/aCCORmL415DNScCFM3Xyl20EjZN5CXKB8JM=";
         platform = "manylinux2014_aarch64";
       };
       aarch64-darwin = {
-        hash = "sha256-AmTFwqjE2huyFwabx6gWdRnymy+pPVqBvlJWzQQb3H4=";
+        hash = "sha256-/eYKR+UW5oXvVidG1RRIMrGEgaXIS9C1QW050wzbVbQ=";
         platform = "macosx_11_0_arm64";
       };
     }
