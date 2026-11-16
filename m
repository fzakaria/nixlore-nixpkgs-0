From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysaunum: 0.7.0 -> 0.8.0
Date: Mon, 16 Nov 2026 13:34:16 +0000
Message-ID: <589018.patch.1fb92cc41d96@nixpkgs.nixlore.dev>
In-Reply-To: <589018@nixpkgs.nixlore.dev>
References: <589018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589018/commits/1fb92cc41d969740b3fdc5a89489932a2412a12b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysaunum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysaunum/default.nix b/pkgs/development/python-modules/pysaunum/default.nix
index 6289cbc495fd..5d3833e0df39 100644
--- a/pkgs/development/python-modules/pysaunum/default.nix
+++ b/pkgs/development/python-modules/pysaunum/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysaunum";
-  version = "0.7.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mettolen";
     repo = "pysaunum";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+aPDiUJFg/keWElHfKeE5tbC7mT4HzHHLMggmrT3u2c=";
+    hash = "sha256-sYdtx3Slb2pi+rSa5jwFXMXn2hEN3KeURy3BO2o2nEY=";
   };
 
   build-system = [ setuptools ];
