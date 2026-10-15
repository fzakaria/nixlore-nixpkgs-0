From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] python3Packages.botocore-stubs: 1.43.112 -> 1.43.113
Date: Thu, 15 Oct 2026 13:52:10 +0000
Message-ID: <574463.patch.d7b370bcc39d@nixpkgs.nixlore.dev>
In-Reply-To: <574463@nixpkgs.nixlore.dev>
References: <574463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574463/commits/d7b370bcc39d79eb994798ae602bc8aea7d3185c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botocore-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/botocore-stubs/default.nix b/pkgs/development/python-modules/botocore-stubs/default.nix
index 3cc071a8abf9..9a940821a27c 100644
--- a/pkgs/development/python-modules/botocore-stubs/default.nix
+++ b/pkgs/development/python-modules/botocore-stubs/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "botocore-stubs";
-  version = "1.43.112";
+  version = "1.43.113";
   pyproject = true;
 
   src = fetchPypi {
     pname = "botocore_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-7aYxXxl2k5r/G5u4vt2I7Mi66aFVGmKyMFDodqQjfdE=";
+    hash = "sha256-Sd7aFm7O7mQkPMoLXcneXOAFlJ3unq1Hf43yK6+u43Q=";
   };
 
   build-system = [ setuptools ];
