From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mfusepy: 3.0.0 -> 3.1.0
Date: Fri, 26 Dec 2025 08:46:37 +0000
Message-ID: <474278.patch.b7562c07e1c5@nixpkgs.nixlore.dev>
In-Reply-To: <474278@nixpkgs.nixlore.dev>
References: <474278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474278/commits/b7562c07e1c58360879316e5d972a65a927c3c55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mfusepy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mfusepy/default.nix b/pkgs/development/python-modules/mfusepy/default.nix
index 668ec2506ec3..0dcd575fbc81 100644
--- a/pkgs/development/python-modules/mfusepy/default.nix
+++ b/pkgs/development/python-modules/mfusepy/default.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  version = "3.0.0";
+  version = "3.1.0";
 in
 buildPythonPackage {
   pname = "mfusepy";
@@ -19,7 +19,7 @@ buildPythonPackage {
     owner = "mxmlnkn";
     repo = "mfusepy";
     tag = "v${version}";
-    hash = "sha256-a0F8zcPfKwkYgbXMrLZZ3+kkMfn+ohqoBFa98yNr8uE=";
+    hash = "sha256-HOibpS6lbrIwhdnbML9nLK9XUo8ILDqAp8ZjGiMKYMQ=";
   };
 
   # If fuse library path cannot be found, use fuse library path in nixpkgs
