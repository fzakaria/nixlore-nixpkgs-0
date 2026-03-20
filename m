From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mfusepy: 3.1.0 -> 3.1.1
Date: Fri, 20 Mar 2026 21:55:44 +0000
Message-ID: <501775.patch.ccc3d60e3bdf@nixpkgs.nixlore.dev>
In-Reply-To: <501775@nixpkgs.nixlore.dev>
References: <501775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501775/commits/ccc3d60e3bdf9544bedc7758afbc8bbd0232100d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mfusepy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mfusepy/default.nix b/pkgs/development/python-modules/mfusepy/default.nix
index 0dcd575fbc81..5037f3e7d252 100644
--- a/pkgs/development/python-modules/mfusepy/default.nix
+++ b/pkgs/development/python-modules/mfusepy/default.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  version = "3.1.0";
+  version = "3.1.1";
 in
 buildPythonPackage {
   pname = "mfusepy";
@@ -19,7 +19,7 @@ buildPythonPackage {
     owner = "mxmlnkn";
     repo = "mfusepy";
     tag = "v${version}";
-    hash = "sha256-HOibpS6lbrIwhdnbML9nLK9XUo8ILDqAp8ZjGiMKYMQ=";
+    hash = "sha256-k7CxATpFTIZfQxnz8aYuyeooFY64JZl7Z8jfH2CtehM=";
   };
 
   # If fuse library path cannot be found, use fuse library path in nixpkgs
