From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-mysqlclient: 2.2.0.20250915 -> 2.2.0.20260508
Date: Sun, 12 Jul 2026 08:06:02 +0000
Message-ID: <540978.patch.2b4712cf55d5@nixpkgs.nixlore.dev>
In-Reply-To: <540978@nixpkgs.nixlore.dev>
References: <540978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540978/commits/2b4712cf55d582b59de7b6cc4a49c300723de45c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-mysqlclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-mysqlclient/default.nix b/pkgs/development/python-modules/types-mysqlclient/default.nix
index f15568dd92a8..ca26a39e0f25 100644
--- a/pkgs/development/python-modules/types-mysqlclient/default.nix
+++ b/pkgs/development/python-modules/types-mysqlclient/default.nix
@@ -5,7 +5,7 @@
   setuptools,
 }:
 let
-  version = "2.2.0.20250915";
+  version = "2.2.0.20260508";
 in
 buildPythonPackage {
   inherit version;
@@ -15,7 +15,7 @@ buildPythonPackage {
   src = fetchPypi {
     inherit version;
     pname = "types_mysqlclient";
-    hash = "sha256-/nCJOVm6w38Xry/MDKGvoXtxRpg+HGzAM2oTFAzO/I0=";
+    hash = "sha256-DrNMz7yF4vf9V3JyNlGtKGPjayeHADO+/ka+crqfz+I=";
   };
 
   build-system = [ setuptools ];
