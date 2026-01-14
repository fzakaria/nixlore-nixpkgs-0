From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aenum: 3.1.15 -> 3.1.16
Date: Wed, 14 Jan 2026 00:37:27 +0000
Message-ID: <479883.patch.cc2487e6470d@nixpkgs.nixlore.dev>
In-Reply-To: <479883@nixpkgs.nixlore.dev>
References: <479883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479883/commits/cc2487e6470dd3e4b59b0f783c6b4fce3eb04882
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aenum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aenum/default.nix b/pkgs/development/python-modules/aenum/default.nix
index 9890e9bc7541..cfa688c7d7c6 100644
--- a/pkgs/development/python-modules/aenum/default.nix
+++ b/pkgs/development/python-modules/aenum/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "aenum";
-  version = "3.1.15";
+  version = "3.1.16";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-jL12zRjE+HD/ObJChNPqAo++hzGljfOqWB5DTFdblVk=";
+    hash = "sha256-v6+Vib20GO46mG2FdQxzGNnSg5wbGh1v6PxT7CAc8UA=";
   };
 
   nativeBuildInputs = [ setuptools ];
