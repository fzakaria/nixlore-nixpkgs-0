From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.itkwasm-downsample: 2.0.0 -> 2.0.2
Date: Sat, 15 Aug 2026 10:12:45 +0000
Message-ID: <552937.patch.7bdf687b09c5@nixpkgs.nixlore.dev>
In-Reply-To: <552937@nixpkgs.nixlore.dev>
References: <552937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552937/commits/7bdf687b09c53f91229e98db61169dc443cf7a83
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/itkwasm-downsample/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/itkwasm-downsample/default.nix b/pkgs/development/python-modules/itkwasm-downsample/default.nix
index 2051e3cde22a..87e39fcce295 100644
--- a/pkgs/development/python-modules/itkwasm-downsample/default.nix
+++ b/pkgs/development/python-modules/itkwasm-downsample/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "itkwasm-downsample";
-  version = "2.0.0";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "itkwasm_downsample";
     inherit (finalAttrs) version;
-    hash = "sha256-LP9sg4VFc1/niioRzAR9cbwdl6fiEkrOpGT7vjj+6LQ=";
+    hash = "sha256-2X//X492VXmV8t2w4BO936XjjkRTBLvPQ+7G82RLonk=";
   };
 
   build-system = [
