From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.cmudict: 1.1.2 -> 1.1.3
Date: Mon, 05 Jan 2026 05:39:05 +0000
Message-ID: <477045.patch.75f384604ee9@nixpkgs.nixlore.dev>
In-Reply-To: <477045@nixpkgs.nixlore.dev>
References: <477045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477045/commits/75f384604ee9aae03e62df53fd63284fe1d1c043
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cmudict/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cmudict/default.nix b/pkgs/development/python-modules/cmudict/default.nix
index b75eb3e66209..e13e07b23717 100644
--- a/pkgs/development/python-modules/cmudict/default.nix
+++ b/pkgs/development/python-modules/cmudict/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "cmudict";
-  version = "1.1.2";
+  version = "1.1.3";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-IhZd73NPGpwZHKFowGbX6lgsi42nkNo+g0TpZeJkfbg=";
+    hash = "sha256-9sHLmi/+zvOHvxobk75sYckbxvQXFPGDw+tNWz4f9fY=";
   };
 
   build-system = [
