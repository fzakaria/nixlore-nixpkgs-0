From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybind11-stubgen: 2.5.5 -> 3.0.0
Date: Wed, 06 May 2026 06:32:22 +0000
Message-ID: <517152.patch.11a9a1ad2dc4@nixpkgs.nixlore.dev>
In-Reply-To: <517152@nixpkgs.nixlore.dev>
References: <517152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517152/commits/11a9a1ad2dc416098f5f9865c98af8641913fd71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybind11-stubgen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybind11-stubgen/default.nix b/pkgs/development/python-modules/pybind11-stubgen/default.nix
index f8cb91097f84..784e240de877 100644
--- a/pkgs/development/python-modules/pybind11-stubgen/default.nix
+++ b/pkgs/development/python-modules/pybind11-stubgen/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pybind11-stubgen";
-  version = "2.5.5";
+  version = "3.0.0";
   pyproject = true;
 
   build-system = [ setuptools ];
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
     owner = "sizmailov";
     repo = "pybind11-stubgen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J2LydgkiNQp+2/agwBCSTtr+Ci4zONLkHmnMLFBww24=";
+    hash = "sha256-xS2fKcMyb6ubv0co3zE3viWXonbj0a6UcST/8GoZ5nE=";
   };
 
   # For testing purposes, the upstream source uses a shell script to build the pybind11
