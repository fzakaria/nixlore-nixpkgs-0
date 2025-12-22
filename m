From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.fastai: 2.8.5 -> 2.8.6
Date: Mon, 22 Dec 2025 08:11:48 +0000
Message-ID: <473213.patch.9a7096a67620@nixpkgs.nixlore.dev>
In-Reply-To: <473213@nixpkgs.nixlore.dev>
References: <473213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473213/commits/9a7096a67620f97f1af618989f990ee17757dd5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastai/default.nix b/pkgs/development/python-modules/fastai/default.nix
index 597ede53046d..95098b61e44f 100644
--- a/pkgs/development/python-modules/fastai/default.nix
+++ b/pkgs/development/python-modules/fastai/default.nix
@@ -17,12 +17,12 @@
 
 buildPythonPackage rec {
   pname = "fastai";
-  version = "2.8.5";
+  version = "2.8.6";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-kq7ndxj8h5nBJTZ8wVenqSquZ6CoqTyde4lQO9rFybY=";
+    hash = "sha256-eZW96Upogr6qws6lD8eX2kywuBmTXsbG7vaQKLwx9y8=";
   };
 
   propagatedBuildInputs = [
