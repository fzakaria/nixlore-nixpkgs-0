From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypandoc: 1.13 -> 1.16.2
Date: Fri, 14 Nov 2025 14:41:40 +0000
Message-ID: <461600.patch.275ed41e416f@nixpkgs.nixlore.dev>
In-Reply-To: <461600@nixpkgs.nixlore.dev>
References: <461600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461600/commits/275ed41e416fd5c9c2932e536d7a30d1b79bde54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypandoc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypandoc/default.nix b/pkgs/development/python-modules/pypandoc/default.nix
index 8536939ad536..27f54ed1a2a7 100644
--- a/pkgs/development/python-modules/pypandoc/default.nix
+++ b/pkgs/development/python-modules/pypandoc/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "pypandoc";
-  version = "1.13";
+  version = "1.16.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "JessicaTegner";
     repo = "pypandoc";
     tag = "v${version}";
-    hash = "sha256-9fpits8O/50maM/e1lVVqBoTwUmcI+/IAYhVX1Pt6ZE=";
+    hash = "sha256-h0Ur5kWyKz1NCEMdnE0eNCYMAEqjx3g/tnfXs1h9zCs=";
   };
 
   patches = [
