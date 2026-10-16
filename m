From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openstacksdk: 4.20.0 -> 4.21.0
Date: Fri, 16 Oct 2026 19:57:01 +0000
Message-ID: <574963.patch.0fc51dcb8615@nixpkgs.nixlore.dev>
In-Reply-To: <574963@nixpkgs.nixlore.dev>
References: <574963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574963/commits/0fc51dcb8615a82f58123a4f44dd36e66a6a8d9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openstacksdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openstacksdk/default.nix b/pkgs/development/python-modules/openstacksdk/default.nix
index 88c9988a8c56..3d67d0ac2b60 100644
--- a/pkgs/development/python-modules/openstacksdk/default.nix
+++ b/pkgs/development/python-modules/openstacksdk/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openstacksdk";
-  version = "4.20.0";
+  version = "4.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "openstacksdk";
     tag = finalAttrs.version;
-    hash = "sha256-5a4BIbdgAauq8dRBhY+8X2Y90HkGxN3X2VXa6iU0e1E=";
+    hash = "sha256-xpA7+KzFxKop2a+L/UTqqAXXcQ7ejsXq94yePWjIIls=";
   };
 
   patches = [
