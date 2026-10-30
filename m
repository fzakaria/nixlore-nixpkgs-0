From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.botocore-stubs: 1.43.121 -> 1.43.122
Date: Fri, 30 Oct 2026 09:08:53 +0000
Message-ID: <580889.patch.8d1ea8f02c00@nixpkgs.nixlore.dev>
In-Reply-To: <580889@nixpkgs.nixlore.dev>
References: <580889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580889/commits/8d1ea8f02c008b2fd8e851a2664d539d6e859528
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botocore-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/botocore-stubs/default.nix b/pkgs/development/python-modules/botocore-stubs/default.nix
index 3ba7d107e15f..3954ce68e818 100644
--- a/pkgs/development/python-modules/botocore-stubs/default.nix
+++ b/pkgs/development/python-modules/botocore-stubs/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "botocore-stubs";
-  version = "1.43.121";
+  version = "1.43.122";
   pyproject = true;
 
   src = fetchPypi {
     pname = "botocore_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-PIaO5hwlIiNI5M3oJL/Bi/Jt7W5kIjnvQUUmBOuuIPQ=";
+    hash = "sha256-PamUtLceVfk5yMVz+O7f4vggow6cCRj9gpzmeMkM2kA=";
   };
 
   build-system = [ setuptools ];
