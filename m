From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.linuxpy: 0.21.0 -> 0.23.0
Date: Tue, 19 Aug 2025 16:40:03 +0000
Message-ID: <435040.patch.2362c3c4fda6@nixpkgs.nixlore.dev>
In-Reply-To: <435040@nixpkgs.nixlore.dev>
References: <435040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435040/commits/2362c3c4fda6753e0c10b0d856e9e0626eaabcd2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/linuxpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/linuxpy/default.nix b/pkgs/development/python-modules/linuxpy/default.nix
index 4b96e11e019f..a0dc4ca8367c 100644
--- a/pkgs/development/python-modules/linuxpy/default.nix
+++ b/pkgs/development/python-modules/linuxpy/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "linuxpy";
-  version = "0.21.0";
+  version = "0.23.0";
 
   pyproject = true;
 
@@ -18,7 +18,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-13TWyTM1FvyAPNUQ4o3yTQHh7ezxysVMiEl+eLDkHGo=";
+    sha256 = "sha256-q3gPUJL8M1krSjcPZokmMNxE+g1WLWFJYP4g6Q5/APc=";
   };
 
   pythonImportsCheck = [ "linuxpy" ];
