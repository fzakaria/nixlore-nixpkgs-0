From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.confuse: 2.0.1 -> 2.1.0
Date: Tue, 20 Jan 2026 21:13:18 +0000
Message-ID: <482076.patch.1627d1ca6de9@nixpkgs.nixlore.dev>
In-Reply-To: <482076@nixpkgs.nixlore.dev>
References: <482076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482076/commits/1627d1ca6de936b04d3e340dde0064a32d3c43b0
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/confuse/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/confuse/default.nix b/pkgs/development/python-modules/confuse/default.nix
index aea56ac9c772..318ae5401525 100644
--- a/pkgs/development/python-modules/confuse/default.nix
+++ b/pkgs/development/python-modules/confuse/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # build-system
-  flit-core,
+  poetry-core,
 
   # dependencies
   pyyaml,
@@ -15,18 +15,18 @@
 
 buildPythonPackage rec {
   pname = "confuse";
-  version = "2.0.1";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "beetbox";
     repo = "confuse";
     rev = "v${version}";
-    hash = "sha256-TVx0cBXv/fIuli/xrFXBAmwJ1rQr5xJL1Q67FaDr4ow=";
+    hash = "sha256-RKiHYAFEvksRLsXC1VrlrKzkPl72dDI4O0Y+X3MrpSs=";
   };
 
   build-system = [
-    flit-core
+    poetry-core
   ];
 
   dependencies = [
