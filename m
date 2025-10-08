From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.f90nml: 1.4.5 -> 1.5
Date: Wed, 08 Oct 2025 16:10:35 +0000
Message-ID: <449980.patch.ab3c29953fa1@nixpkgs.nixlore.dev>
In-Reply-To: <449980@nixpkgs.nixlore.dev>
References: <449980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449980/commits/ab3c29953fa1bc460a72e79c94eb2e2b3c0e55a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/f90nml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/f90nml/default.nix b/pkgs/development/python-modules/f90nml/default.nix
index b07891d2c0d1..a69726fa9688 100644
--- a/pkgs/development/python-modules/f90nml/default.nix
+++ b/pkgs/development/python-modules/f90nml/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "f90nml";
-  version = "1.4.5";
+  version = "1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "marshallward";
     repo = "f90nml";
     rev = "v" + version;
-    hash = "sha256-EbfQU4+JuFEfHiivVOCOuTCqtBVbILapJ7A0Bx90cdQ=";
+    hash = "sha256-AtFyHCbt74246uFBhDjw144CfxVq8r7fsgDC36plz+I=";
   };
 
   build-system = [ setuptools-scm ];
