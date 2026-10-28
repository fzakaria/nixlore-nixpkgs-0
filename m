From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.urwidtrees: 1.0.4 -> 1.1.1
Date: Wed, 28 Oct 2026 15:44:28 +0000
Message-ID: <580102.patch.7ca111e89345@nixpkgs.nixlore.dev>
In-Reply-To: <580102@nixpkgs.nixlore.dev>
References: <580102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580102/commits/7ca111e8934541541aa2e017f48cad30a00d8a92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/urwidtrees/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/urwidtrees/default.nix b/pkgs/development/python-modules/urwidtrees/default.nix
index a05eb6734806..281ddea4b820 100644
--- a/pkgs/development/python-modules/urwidtrees/default.nix
+++ b/pkgs/development/python-modules/urwidtrees/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "urwidtrees";
-  version = "1.0.4";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pazz";
     repo = "urwidtrees";
     tag = version;
-    hash = "sha256-MQy2b0Q3gTbY8lmmt39Z1Nix0UpQtj+14T/zE1F/YJ4=";
+    hash = "sha256-wpExbu3kRUarmUTPBJE9QgTePfOw4L7lwQfWMnDI3CU=";
   };
 
   nativeBuildInputs = [ setuptools ];
