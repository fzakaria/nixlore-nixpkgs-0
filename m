From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.entrance: 1.1.20 -> 1.1.21
Date: Wed, 14 Jan 2026 09:29:13 +0000
Message-ID: <479982.patch.2ea03fd8d4c5@nixpkgs.nixlore.dev>
In-Reply-To: <479982@nixpkgs.nixlore.dev>
References: <479982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479982/commits/2ea03fd8d4c525b0a001fb2010deadf20311cb36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/entrance/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/entrance/default.nix b/pkgs/development/python-modules/entrance/default.nix
index c5aea78bb920..0360444e0408 100644
--- a/pkgs/development/python-modules/entrance/default.nix
+++ b/pkgs/development/python-modules/entrance/default.nix
@@ -35,12 +35,12 @@ in
 
 buildPythonPackage rec {
   pname = "entrance";
-  version = "1.1.20";
+  version = "1.1.21";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-PvsP6HXCllW102h3o7abz9uC2AZTwvg5qIqP+rdkk6Y=";
+    hash = "sha256-1rKQPIhnVVtM93K3Ppg+m4/L4k0YD+mcE9bZhDmfmbo=";
   };
 
   # The versions of `sanic` and `websockets` in nixpkgs only support 3.6 or later
