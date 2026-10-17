From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyschlage: 2026.9.0 -> 2026.10.1
Date: Sat, 17 Oct 2026 10:40:52 +0000
Message-ID: <575207.patch.60e355e8366f@nixpkgs.nixlore.dev>
In-Reply-To: <575207@nixpkgs.nixlore.dev>
References: <575207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575207/commits/60e355e8366f0884966f52e12db9bde686e7e2da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyschlage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyschlage/default.nix b/pkgs/development/python-modules/pyschlage/default.nix
index 80f32f15eb7c..75f9c1ba9813 100644
--- a/pkgs/development/python-modules/pyschlage/default.nix
+++ b/pkgs/development/python-modules/pyschlage/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pyschlage";
-  version = "2026.9.0";
+  version = "2026.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dknowles2";
     repo = "pyschlage";
     tag = version;
-    hash = "sha256-P5YH3v03vWHRkVeOkrfMU/Xy5hPG2sk116/fVZVmsqU=";
+    hash = "sha256-9AqFVK8hwHG4Wkyob1C/MAEkpyzshlFDxIRzk7t7bDw=";
   };
 
   build-system = [
