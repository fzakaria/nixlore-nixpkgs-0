From: =?utf-8?q?Michal_Koutensk=C3=BD?= <michal@koutensky.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiosonos: 0.1.16 -> 0.4.0
Date: Wed, 18 Nov 2026 09:09:40 +0000
Message-ID: <589831.patch.a9bf7f7ead84@nixpkgs.nixlore.dev>
In-Reply-To: <589831@nixpkgs.nixlore.dev>
References: <589831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589831/commits/a9bf7f7ead848d4d824f959de1d4b2d0cb6a3b27
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosonos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosonos/default.nix b/pkgs/development/python-modules/aiosonos/default.nix
index 94b5dd69a1d6..5b1405cbe6fd 100644
--- a/pkgs/development/python-modules/aiosonos/default.nix
+++ b/pkgs/development/python-modules/aiosonos/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiosonos";
-  version = "0.1.16";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "aiosonos";
     tag = finalAttrs.version;
-    hash = "sha256-J2ebWBAEW/kzSdUv5Nl3TOdNNS9nOiW1hOLaEZrjqxA=";
+    hash = "sha256-ovZeLJRKVck1gv8vkph6k1cAK0XDdq/Idpb1z6K4O+k=";
   };
 
   build-system = [ setuptools ];
