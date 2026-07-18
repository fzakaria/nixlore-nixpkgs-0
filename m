From: "robbedewaele" <robbedewaele11@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-containerregistry: drop deprecated msrestazure dependency
Date: Sat, 18 Jul 2026 10:05:59 +0000
Message-ID: <543182.patch.76ac2a2a9e33@nixpkgs.nixlore.dev>
In-Reply-To: <543182@nixpkgs.nixlore.dev>
References: <543182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543182/commits/76ac2a2a9e3398e032dd17cdc75fd20c3dbd3f84
X-GitHub-Login: RobbeDeWaele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-containerregistry/default.nix          | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-containerregistry/default.nix b/pkgs/development/python-modules/azure-containerregistry/default.nix
index fedffb65f7cb..d1abb9313247 100644
--- a/pkgs/development/python-modules/azure-containerregistry/default.nix
+++ b/pkgs/development/python-modules/azure-containerregistry/default.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   azure-core,
   msrest,
-  msrestazure,
   isodate,
   setuptools,
 }:
@@ -25,7 +24,6 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     azure-core
     msrest
-    msrestazure
     isodate
   ];
 
