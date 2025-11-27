From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zigpy: 0.88.0 -> 0.89.0
Date: Thu, 27 Nov 2025 21:01:37 +0000
Message-ID: <465738.patch.e1dc121fcbd4@nixpkgs.nixlore.dev>
In-Reply-To: <465738@nixpkgs.nixlore.dev>
References: <465738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465738/commits/e1dc121fcbd4021ba36eb5d97e0fd9bacf39e49e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zigpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy/default.nix b/pkgs/development/python-modules/zigpy/default.nix
index b6975018854a..1118f3a224a6 100644
--- a/pkgs/development/python-modules/zigpy/default.nix
+++ b/pkgs/development/python-modules/zigpy/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "zigpy";
-  version = "0.88.0";
+  version = "0.89.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zigpy";
     repo = "zigpy";
     tag = version;
-    hash = "sha256-jYhanzekQIIBSqoB/8sToKOhAS/Cicx5OJ83XxWTp7E=";
+    hash = "sha256-t2O3cYpXA/HCidpkguIEa38TDuPrxbLP2y8ovamx8Nc=";
   };
 
   postPatch = ''
