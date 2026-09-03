From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.patool: 4.0.5 -> 4.1.0
Date: Thu, 03 Sep 2026 12:58:37 +0000
Message-ID: <559520.patch.ffda5bd969cc@nixpkgs.nixlore.dev>
In-Reply-To: <559520@nixpkgs.nixlore.dev>
References: <559520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559520/commits/ffda5bd969ccc35babac72393c783e2b05591af8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/patool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/patool/default.nix b/pkgs/development/python-modules/patool/default.nix
index 72015ea22c5d..59b57e76163f 100644
--- a/pkgs/development/python-modules/patool/default.nix
+++ b/pkgs/development/python-modules/patool/default.nix
@@ -41,7 +41,7 @@ let
 in
 buildPythonPackage rec {
   pname = "patool";
-  version = "4.0.5";
+  version = "4.1.0";
   format = "setuptools";
 
   #pypi doesn't have test data
@@ -49,7 +49,7 @@ buildPythonPackage rec {
     owner = "wummel";
     repo = "patool";
     tag = version;
-    hash = "sha256-Vo13tbZpMg8tc9LNBqTE+ypEkobU90hbEVq1bI++pUw=";
+    hash = "sha256-gLdPh9i8hKiJlQNmn81bP9MP/XBRbR3jhtczQplo1HY=";
   };
 
   postPatch = ''
