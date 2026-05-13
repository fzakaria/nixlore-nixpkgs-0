From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.verilogae: 24.0.0mob-unstable-2026-08-01 -> 24.0.2mob-unstable-2026-12-02
Date: Wed, 13 May 2026 06:57:36 +0000
Message-ID: <519666.patch.93428629b4e3@nixpkgs.nixlore.dev>
In-Reply-To: <519666@nixpkgs.nixlore.dev>
References: <519666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519666/commits/93428629b4e3cc28fa92ca992f05eb533b875f26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/verilogae/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/verilogae/default.nix b/pkgs/development/python-modules/verilogae/default.nix
index ea5f7fffa954..b94dc0a15dc2 100644
--- a/pkgs/development/python-modules/verilogae/default.nix
+++ b/pkgs/development/python-modules/verilogae/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage.override { stdenv = llvmPackages.stdenv; } rec {
   pname = "verilogae";
-  version = "24.0.0mob-unstable-2026-08-01";
+  version = "24.0.2mob-unstable-2026-12-02";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OpenVAF";
     repo = "OpenVAF-Reloaded";
-    rev = "3369a83f9c626f6d298f9f881379f561ce432e27";
-    hash = "sha256-+7Ni75QPkgHm1jh7ppiP0oRtDhmzV3OpNqpPWtGhVF4=";
+    rev = "de3a3905fcbe591dc413b42909b1010cb68b40ec";
+    hash = "sha256-GddwNLHpP5i9ftmObtutmw1/JvGjmyQtqRbPFHRfRtI=";
   };
 
   # upstream's ./configure is an LLVM auto-detection script, not autotools
@@ -41,7 +41,7 @@ buildPythonPackage.override { stdenv = llvmPackages.stdenv; } rec {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-+jvaiBCmjd3RrlES+Sc1SskEMOtO1ykOdInMTH/Gazo=";
+    hash = "sha256-V9dM3kWBSr1p5JS2W1E3trvGcSlxffK7rv4XK5ZMFaU=";
   };
 
   nativeBuildInputs = [
