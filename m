From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Revert "python3Packages.pyobjc-framework-Quartz: 11.1 -> 12.1"
Date: Wed, 18 Feb 2026 03:04:00 +0000
Message-ID: <491592.patch.2d5cb4782f80@nixpkgs.nixlore.dev>
In-Reply-To: <491592@nixpkgs.nixlore.dev>
References: <491592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491592/commits/2d5cb4782f80468e8c3a1d8cc0642aeefec01461
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7b813bc5fff3715469e366da2ea00cc40d2c776f.

Hash is somehow invalid and even after fixing it doesn't build.
---
 .../python-modules/pyobjc-framework-Quartz/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyobjc-framework-Quartz/default.nix b/pkgs/development/python-modules/pyobjc-framework-Quartz/default.nix
index ee4d328f8398..0c238cbb69d0 100644
--- a/pkgs/development/python-modules/pyobjc-framework-Quartz/default.nix
+++ b/pkgs/development/python-modules/pyobjc-framework-Quartz/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyobjc-framework-Quartz";
-  version = "12.1";
+  version = "11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ronaldoussoren";
     repo = "pyobjc";
     tag = "v${version}";
-    hash = "sha256-mKrn8p6zP53sGCpFjBEWqGNx5MVXcE9x9nlTrzTdPBM=";
+    hash = "sha256-2qPGJ/1hXf3k8AqVLr02fVIM9ziVG9NMrm3hN1de1Us=";
   };
 
   sourceRoot = "${src.name}/pyobjc-framework-Quartz";
