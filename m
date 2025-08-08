From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.torchvision: 0.22.1 -> 0.23.0
Date: Fri, 08 Aug 2025 09:50:43 +0000
Message-ID: <431973.patch.fe5e41d7ffc0@nixpkgs.nixlore.dev>
In-Reply-To: <431973@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973/commits/fe5e41d7ffc0421f0913e8472ce6238ed0daf8e3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/vision/compare/v0.22.1...v0.23.0

Changelog: https://github.com/pytorch/vision/releases/tag/v0.23.0
---
 pkgs/development/python-modules/torchvision/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
index 7c7f00a72f1c..bec58361183e 100644
--- a/pkgs/development/python-modules/torchvision/default.nix
+++ b/pkgs/development/python-modules/torchvision/default.nix
@@ -29,7 +29,7 @@ let
   inherit (torch) cudaCapabilities cudaPackages cudaSupport;
 
   pname = "torchvision";
-  version = "0.22.1";
+  version = "0.23.0";
 in
 buildPythonPackage {
   format = "setuptools";
@@ -41,7 +41,7 @@ buildPythonPackage {
     owner = "pytorch";
     repo = "vision";
     tag = "v${version}";
-    hash = "sha256-KYIhd0U2HdvNt/vjQ8wA/6l/ZCF8wBm4NrOMgBtoWG4=";
+    hash = "sha256-BfGTq9BsmO5TtQrDED35aaT9quleZ9rcr/81ShfvCbQ=";
   };
 
   nativeBuildInputs = [
