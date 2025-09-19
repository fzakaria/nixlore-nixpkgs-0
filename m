From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.waterfurnace: 1.1.0 -> 1.2.0
Date: Fri, 19 Sep 2025 23:49:58 +0000
Message-ID: <444469.patch.22bdff5f92e4@nixpkgs.nixlore.dev>
In-Reply-To: <444469@nixpkgs.nixlore.dev>
References: <444469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444469/commits/22bdff5f92e4c21bb388cbcef387dbcf3a2907b3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sdague/waterfurnace/blob/v1.2.0/HISTORY.rst
---
 pkgs/development/python-modules/waterfurnace/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/waterfurnace/default.nix b/pkgs/development/python-modules/waterfurnace/default.nix
index 7ec4a8f21af1..696506272078 100644
--- a/pkgs/development/python-modules/waterfurnace/default.nix
+++ b/pkgs/development/python-modules/waterfurnace/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "waterfurnace";
-  version = "1.1.0";
+  version = "1.2.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "sdague";
     repo = "waterfurnace";
     tag = "v${version}";
-    sha256 = "1ba247fw1fvi7zy31zj2wbjq7fajrbxhp139cl9jj67rfvxfv8xf";
+    sha256 = "sha256-lix8dU9PxlsXIzKNFuUJkd80cUYXfTXSnFLu1ULACkE=";
   };
 
   postPatch = ''
