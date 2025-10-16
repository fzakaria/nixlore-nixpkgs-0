From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lmdb: 1.7.3 -> 1.7.5
Date: Thu, 16 Oct 2025 16:17:51 +0000
Message-ID: <452640.patch.e7fe62fc8e53@nixpkgs.nixlore.dev>
In-Reply-To: <452640@nixpkgs.nixlore.dev>
References: <452640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452640/commits/e7fe62fc8e53c0502680daacc9a832d35fe35696
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lmdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lmdb/default.nix b/pkgs/development/python-modules/lmdb/default.nix
index 5d604682a826..7b55ee73184b 100644
--- a/pkgs/development/python-modules/lmdb/default.nix
+++ b/pkgs/development/python-modules/lmdb/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "lmdb";
-  version = "1.7.3";
+  version = "1.7.5";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-1KJ7evT+OPNAnZ+/v0e2F7PZTe6YoAvIwqgzbM0/mxU=";
+    hash = "sha256-8GBHUXYssJcFnVQSRExAV7lfOGx+2Vg2PPY/RT5RCNo=";
   };
 
   build-system = [ setuptools ];
