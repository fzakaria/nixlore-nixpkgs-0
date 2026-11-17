From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python3Packages.aioquic: 1.3.0 -> 1.7.2
Date: Tue, 17 Nov 2026 09:43:11 +0000
Message-ID: <589427.patch.f24d32721f47@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/f24d32721f47e4ef493f8b6b3e8548d29a9945b2
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/aiortc/aioquic/blob/1.7.2/docs/changelog.rst
---
 pkgs/development/python-modules/aioquic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioquic/default.nix b/pkgs/development/python-modules/aioquic/default.nix
index ce7d3959d24c..d54954d777d9 100644
--- a/pkgs/development/python-modules/aioquic/default.nix
+++ b/pkgs/development/python-modules/aioquic/default.nix
@@ -15,12 +15,12 @@
 
 buildPythonPackage rec {
   pname = "aioquic";
-  version = "1.3.0";
+  version = "1.7.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-KNBwshg+PnmvqdTnvVWJYNDVOuuYvAzwo1iyebp5fJI=";
+    hash = "sha256-Te98sKaS3BLJlcw5epP0G3jMMLe/B4dpw6O7G6nc82I=";
   };
 
   build-system = [ setuptools ];
