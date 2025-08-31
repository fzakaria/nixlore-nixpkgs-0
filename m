From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandoc-imagine: 0.1.6 -> 0.1.7
Date: Sun, 31 Aug 2025 10:05:07 +0000
Message-ID: <438847.patch.96cda2c1a1fd@nixpkgs.nixlore.dev>
In-Reply-To: <438847@nixpkgs.nixlore.dev>
References: <438847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438847/commits/96cda2c1a1fde8f52a760be4175d467db2130996
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pandoc-imagine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/pandoc-imagine/default.nix b/pkgs/tools/misc/pandoc-imagine/default.nix
index 49ec4a221a5b..305d7b92a12a 100644
--- a/pkgs/tools/misc/pandoc-imagine/default.nix
+++ b/pkgs/tools/misc/pandoc-imagine/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonApplication rec {
   pname = "pandoc-imagine";
-  version = "0.1.6";
+  version = "0.1.7";
   format = "setuptools";
 
   src = fetchFromGitHub {
     repo = "imagine";
     owner = "hertogp";
     rev = version;
-    sha256 = "1wpnckc7qyrf6ga5xhr6gv38k1anpy9nx888n7n3rh6nixzcz2dw";
+    sha256 = "sha256-IJAXrJakKjROF2xi9dsLvGzyGIyB+GDnx/Z7BRlwSqc=";
   };
 
   propagatedBuildInputs = [
