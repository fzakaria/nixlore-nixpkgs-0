From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Revert "python3Packages.pyobjc-framework-WebKit: 11.1 -> 12.1"
Date: Wed, 18 Feb 2026 03:03:58 +0000
Message-ID: <491592.patch.a6e8ee79491f@nixpkgs.nixlore.dev>
In-Reply-To: <491592@nixpkgs.nixlore.dev>
References: <491592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491592/commits/a6e8ee79491f9a53a5dabfe01dcdc35881d0f53e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit da498992824f5940894f349d66e088093f1a92c5.

Hash is somehow invalid and even after fixing it doesn't build.
---
 .../python-modules/pyobjc-framework-WebKit/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyobjc-framework-WebKit/default.nix b/pkgs/development/python-modules/pyobjc-framework-WebKit/default.nix
index a31db7779b49..9e466395e469 100644
--- a/pkgs/development/python-modules/pyobjc-framework-WebKit/default.nix
+++ b/pkgs/development/python-modules/pyobjc-framework-WebKit/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyobjc-framework-WebKit";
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
 
   sourceRoot = "${src.name}/pyobjc-framework-WebKit";
