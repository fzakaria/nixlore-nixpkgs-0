From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.itkwasm-downsample: 1.8.1 -> 2.0.0
Date: Fri, 07 Aug 2026 08:36:43 +0000
Message-ID: <550116.patch.13e63ee0f812@nixpkgs.nixlore.dev>
In-Reply-To: <550116@nixpkgs.nixlore.dev>
References: <550116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550116/commits/13e63ee0f812228e8a4f55cacf91398dd363f90d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/itkwasm-downsample/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/itkwasm-downsample/default.nix b/pkgs/development/python-modules/itkwasm-downsample/default.nix
index 6e0176183017..2051e3cde22a 100644
--- a/pkgs/development/python-modules/itkwasm-downsample/default.nix
+++ b/pkgs/development/python-modules/itkwasm-downsample/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "itkwasm-downsample";
-  version = "1.8.1";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "itkwasm_downsample";
     inherit (finalAttrs) version;
-    hash = "sha256-tKkct5+39p5jM/vBj3RTSM1YZZoLnajh85Eon4/wavs=";
+    hash = "sha256-LP9sg4VFc1/niioRzAR9cbwdl6fiEkrOpGT7vjj+6LQ=";
   };
 
   build-system = [
