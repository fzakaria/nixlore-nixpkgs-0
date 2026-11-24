From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.frida-python: 17.26.2 -> 17.27.5
Date: Tue, 24 Nov 2026 05:00:54 +0000
Message-ID: <592425.patch.1400c2b6fd92@nixpkgs.nixlore.dev>
In-Reply-To: <592425@nixpkgs.nixlore.dev>
References: <592425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592425/commits/1400c2b6fd92b822fe8d0120e481ba2cb2788d34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/frida-python/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/frida-python/default.nix b/pkgs/development/python-modules/frida-python/default.nix
index 73723f81f8f9..805894045632 100644
--- a/pkgs/development/python-modules/frida-python/default.nix
+++ b/pkgs/development/python-modules/frida-python/default.nix
@@ -5,7 +5,7 @@
   buildPythonPackage,
 }:
 let
-  version = "17.26.2";
+  version = "17.27.5";
   format = "wheel";
   inherit (stdenvNoCC.hostPlatform) system;
 
@@ -13,15 +13,15 @@ let
   pypiMeta =
     {
       x86_64-linux = {
-        hash = "sha256-gb+F0GV+77muXvkyp2GORgU0prr8G94Kaqd9f1dS61o=";
+        hash = "sha256-H7BWLK6Po+kjG6RwORyvNCueq4azf5015pumW1g32PE=";
         platform = "manylinux1_x86_64";
       };
       aarch64-linux = {
-        hash = "sha256-9sUaarEDj1S8N8APql+26X67p8xDhNelyUnpRvwwcTI=";
+        hash = "sha256-zJChZGDaUPXZU/eGm2Tmk8ohdL+l8a1+d4SsJovhDoY=";
         platform = "manylinux2014_aarch64";
       };
       aarch64-darwin = {
-        hash = "sha256-59sYvYjtkqrkJcnZZAANybTbn1IfJ9mkuWpueIzUVXY=";
+        hash = "sha256-KlSQ7SVBxGX4BbplDuvCO0QqBsb54yj5hfDVrVNQBuE=";
         platform = "macosx_11_0_arm64";
       };
     }
