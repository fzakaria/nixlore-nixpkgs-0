From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.txaio: 25.6.1 -> 25.9.2
Date: Mon, 29 Sep 2025 19:10:32 +0000
Message-ID: <447275.patch.7a28425cf710@nixpkgs.nixlore.dev>
In-Reply-To: <447275@nixpkgs.nixlore.dev>
References: <447275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447275/commits/7a28425cf710cd45cb7e150f72052eb56692f62c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/txaio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/txaio/default.nix b/pkgs/development/python-modules/txaio/default.nix
index 1fd17311aadf..59d22b406146 100644
--- a/pkgs/development/python-modules/txaio/default.nix
+++ b/pkgs/development/python-modules/txaio/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "txaio";
-  version = "25.6.1";
+  version = "25.9.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-2MA9yoI1Fcm8qSDfM1BJI65U8tq/R2zFqe1cwWke1oc=";
+    hash = "sha256-5CAEoHfALrWBn/AEpJieSdsRODZwhDDVnLE9Mb0wkJk=";
   };
 
   propagatedBuildInputs = [
