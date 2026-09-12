From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patool: 4.0.5 -> 4.1.0
Date: Sat, 12 Sep 2026 15:44:14 +0000
Message-ID: <562623.patch.86bceb9effe8@nixpkgs.nixlore.dev>
In-Reply-To: <562623@nixpkgs.nixlore.dev>
References: <562623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562623/commits/86bceb9effe8e0c1a0014d4e3cff41ff5f460b78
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
