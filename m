From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.podman: 5.6.0 -> 5.7.0
Date: Sun, 01 Feb 2026 01:16:46 +0000
Message-ID: <485789.patch.8f5dacdbed9b@nixpkgs.nixlore.dev>
In-Reply-To: <485789@nixpkgs.nixlore.dev>
References: <485789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485789/commits/8f5dacdbed9be45acffae4338451782051df0c89
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/containers/podman-py/releases/tag/v5.7.0
---
 pkgs/development/python-modules/podman/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/podman/default.nix b/pkgs/development/python-modules/podman/default.nix
index 7926856bc942..e7beea049a9c 100644
--- a/pkgs/development/python-modules/podman/default.nix
+++ b/pkgs/development/python-modules/podman/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "podman";
-  version = "5.6.0";
+  version = "5.7.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "containers";
     repo = "podman-py";
     tag = "v${version}";
-    hash = "sha256-VlPhW0FL51EQQRlDrd0F3ByXu/xpydXLSCM5umzpIW0=";
+    hash = "sha256-5GbgqwsFBXE3kXdOpbbcmIEkj5FWNBqyWdq2tZQbvK8=";
   };
 
   build-system = [ setuptools ];
@@ -65,6 +65,7 @@ buildPythonPackage rec {
     # Access to the host's filesystem
     "podman/tests/integration/test_container_create.py"
     "podman/tests/unit/test_utils.py"
+    "podman/tests/integration/test_volumes.py"
   ];
 
   meta = {
